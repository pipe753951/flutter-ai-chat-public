import 'package:flutter/material.dart';
import 'package:audio_waveforms/audio_waveforms.dart';

import 'package:yes_no_app/config/helpers/helpers.dart';
import 'package:yes_no_app/features/chat/domain/domain.dart';

import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

class VoiceBubbleMessage extends StatelessWidget {
  final VoiceMessage voiceMessage;

  const VoiceBubbleMessage({super.key, required this.voiceMessage});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: _VoiceBubbleMessagePlayer(
          voiceMessage: voiceMessage,
          playerWaveWidth: 160,
        ),
      ),
    );
  }
}

class _VoiceBubbleMessagePlayer extends StatefulWidget {
  const _VoiceBubbleMessagePlayer({
    required this.voiceMessage,
    required this.playerWaveWidth,
  });

  // Customization: width of the wave player (and other components)
  final double playerWaveWidth;

  final VoiceMessage voiceMessage;

  @override
  State<_VoiceBubbleMessagePlayer> createState() =>
      _VoiceBubbleMessagePlayerState();
}

class _VoiceBubbleMessagePlayerState extends State<_VoiceBubbleMessagePlayer> {
  // Player Controller
  final PlayerController playerController = PlayerController();

  // Player Duration
  int currentVoiceMessageDuration = 0;

  // Future that prepares player (future is not used directly to don't repeat execution while changing state)
  late Future<void> _preparePlayerFuture;

  // Default player style
  final audioPlayerSlideStyle = PlayerWaveStyle(
    fixedWaveColor: Colors.grey, // Color del audio que falta por oír
    liveWaveColor: Colors.white, // Color del audio ya reproducido
    spacing: 3, // Espacio entre barras
    waveThickness: 2, // Grosor de cada barra
  );

  @override
  void initState() {
    super.initState();

    // Run preparePlayerFuture
    _preparePlayerFuture = _preparePlayer();
  }

  @override
  void dispose() {
    _cleanupPlayer();
    super.dispose();
  }

  /// Stop player before dispose widget to prevent that MediaCodec
  /// entries on a illegal state when tries to close a open extraction.
  Future<void> _cleanupPlayer() async {
    try {
      // Verify if player is playing audio to stop it.
      if (playerController.playerState.isPlaying) {
        await playerController.stopPlayer();
      }

      // Dispose playerController.
      playerController.dispose();
    } catch (exception) {
      debugPrint('Error on disposing playerController: $exception');
    }
  }

  /// Prepare player.
  Future<void> _preparePlayer() async {
    try {
      // Set number of samples.
      final int noOfSamples = audioPlayerSlideStyle.getSamplesForWidth(
        widget.playerWaveWidth,
      );

      // Verify if widget is mounted before proceed.
      if (!mounted) return;

      // Prepare player.
      await playerController.preparePlayer(
        path: widget.voiceMessage.location,
        shouldExtractWaveform: true,

        // Usamos un valor fijo o calculado una vez
        noOfSamples: noOfSamples,
      );

      // Verify if widget is mounted before continue.
      if (!mounted) return;

      await playerController.setFinishMode(finishMode: FinishMode.pause);

      // Listen to state changes to update play/pause icon button.
      playerController.onPlayerStateChanged.listen((_) {
        if (mounted) setState(() {});
      });
    } catch (exception) {
      debugPrint('Error when preparing audio: $exception');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMessageMine = widget.voiceMessage.fromWho == FromWho.me;

    return FutureBuilder(
      // 3. Usamos la variable guardada, no la función directa
      future: _preparePlayerFuture,
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return _LoadingMessageIndicator(isMessageMine: isMessageMine);
        }

        return Row(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Play / Pause button
            _PlayingSwitcherButton(
              playerController: playerController,
              isMessageMine: isMessageMine,
              onTap: () async {
                if (playerController.playerState.isPlaying) {
                  await playerController.pausePlayer();
                } else {
                  playerController.startPlayer();
                }
                setState(() {});
              },
            ),
            // Voice message title + Player status
            _PlayerStatus(
              voiceMessage: widget.voiceMessage,
              playerController: playerController,
              audioPlayerSlideStyle: audioPlayerSlideStyle,
              playerWaveWidth: widget.playerWaveWidth,
            ),
          ],
        );
      },
    );
  }
}

class _LoadingMessageIndicator extends StatelessWidget {
  const _LoadingMessageIndicator({required this.isMessageMine});

  final bool isMessageMine;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: 16,
      children: [
        CustomIconButton(
          icon: SizedBox.square(
            dimension: 30,
            child: CircularProgressIndicator(
              year2023: false,
              strokeWidth: 3,
              color: isMessageMine
                  ? colorScheme.primaryContainer
                  : colorScheme.onPrimary,
            ),
          ),

          background: isMessageMine
              ? colorScheme.onPrimaryContainer
              : colorScheme.primary,
        ),

        Expanded(
          child: LinearProgressIndicator(
            year2023: false,
            backgroundColor: isMessageMine
                ? colorScheme.onPrimaryContainer.withValues(alpha: 0.5)
                : colorScheme.primary,
            color: isMessageMine
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSecondaryContainer,
          ),
        ),
      ],
    );
  }
}

class _PlayingSwitcherButton extends StatelessWidget {
  const _PlayingSwitcherButton({
    required this.playerController,
    required this.isMessageMine,
    required this.onTap,
  });

  final PlayerController playerController;
  final bool isMessageMine;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return CustomIconButton(
      onTap: onTap,
      icon: playerController.playerState.isPlaying
          ? Icon(
              Icons.pause_rounded,
              size: 40,
              color: isMessageMine
                  ? colorScheme.primaryContainer
                  : colorScheme.onSecondary,
            )
          : Icon(
              Icons.play_arrow_rounded,
              size: 40,
              color: isMessageMine
                  ? colorScheme.primaryContainer
                  : colorScheme.onSecondary,
            ),

      background: isMessageMine
          ? colorScheme.onPrimaryContainer
          : colorScheme.primary,
    );
  }
}

class _PlayerStatus extends StatelessWidget {
  const _PlayerStatus({
    required this.voiceMessage,
    required this.playerController,
    required this.audioPlayerSlideStyle,
    required this.playerWaveWidth,
  });

  final VoiceMessage voiceMessage;
  final PlayerController playerController;
  final PlayerWaveStyle audioPlayerSlideStyle;
  final double playerWaveWidth;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    final bool isMessageMine = voiceMessage.fromWho == FromWho.me;

    // Container that defines min height of player status.
    return Container(
      constraints: BoxConstraints(minHeight: 50),
      // Column
      child: Column(
        spacing: 2,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Voice message title (if avaliable)
          if (voiceMessage.title != null)
            Text(
              voiceMessage.title!,
              style: textTheme.titleMedium?.copyWith(
                height: 0,
                fontWeight: FontWeight.w700,
                color: isMessageMine
                    ? colorScheme.onPrimaryContainer
                    : colorScheme.primary,
              ),
            ),
          // Voice Message Waveforms
          AudioFileWaveforms(
            size: Size(playerWaveWidth, 15),
            playerController: playerController,
            enableSeekGesture: true,
            waveformType: WaveformType.fitWidth,
            playerWaveStyle: audioPlayerSlideStyle,
          ),
          // Message duration and dot (is message is mine)
          Row(
            spacing: 4,
            children: [
              StreamBuilder(
                stream: playerController.onCurrentDurationChanged,
                builder: (context, snapshot) {
                  final int currentMs = snapshot.data ?? 0;
                  return (isMessageMine)
                      ? Text(
                          HumanDuration.formatDuration(milliseconds: currentMs),
                          style: textTheme.labelSmall,
                        )
                      : Text(
                          '${HumanDuration.formatDuration(milliseconds: currentMs)} / ${HumanDuration.formatDuration(milliseconds: playerController.maxDuration)}',
                          style: textTheme.labelSmall,
                        );
                },
              ),
              if (isMessageMine) Dot(),
            ],
          ),
        ],
      ),
    );
  }
}
