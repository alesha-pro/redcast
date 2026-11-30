import Foundation

/// What `SettingsBackup.SettingsData` carries, written out so a new setting has to be considered.
enum SettingsBackupCoverage {
    static let mirrored: [String: AppSettingsKey] = [
        "clipboardEnabled": .clipboardEnabled,
        "clipboardRetentionDays": .clipboardRetention,
        "clipboardDefaultAction": .clipboardDefaultAction,
        "clipboardDisabledApps": .clipboardDisabledApps,
        "hyperKey": .hyperKey,
        "hyperKeyIncludesShift": .hyperKeyIncludesShift,
        "hyperKeyQuickPress": .hyperKeyQuickPress,
        "hyperKeySecureInputCompatibility": .hyperKeySecureInputCompatibility,
        "showInMenuBar": .showInMenuBar,
        "automaticallyCheckForUpdates": .automaticallyCheckForUpdates,
        "emojiSkinTone": .emojiSkinTone,
        "emojiGridColumns": .emojiGridColumns,
        "popToRootSeconds": .popToRootTimeout,
        "escapeKeyBehavior": .escapeKeyBehavior,
        "appearance": .appearance,
        "interfaceMaterial": .interfaceMaterial,
        "language": .language,
        "calcNumberStyle": .calcNumberStyle,
        "interfaceSize": .interfaceSize,
        "compactMode": .compactMode,
        "showFavoritesInCompactMode": .showFavoritesInCompactMode,
        "searchScopes": .searchScopes,
        "launcherShowsSuggestions": .launcherShowsSuggestions,
        "rootSearchSensitivity": .rootSearchSensitivity,
        "openOnCursorScreen": .openOnCursorScreen,
        "paletteDraggable": .paletteDraggable,
        "colorfulIcons": .colorfulIcons,  // Fork: Colourful Icons
        "animationsEnabled": .animationsEnabled,
        "fileSearchEnabled": .fileSearchEnabled,
        "fileSearchScopes": .fileSearchScopes,
        "fileSearchIgnorePatterns": .fileSearchIgnorePatterns,
        "fileSearchRemovedDefaultPatterns": .fileSearchRemovedDefaultPatterns,
        "fileSearchShowInLauncher": .fileSearchShowInLauncher,
        "notesEnabled": .notesEnabled,
        "notesRendersMarkdown": .notesRendersMarkdown,
        "notesShowsFormattingBar": .notesShowsFormattingBar,
        "customCommandsEnabled": .customCommandsEnabled,
        "customCommandsShowInLauncher": .customCommandsShowInLauncher,
        "snippetsShowInLauncher": .snippetsShowInLauncher,
        "navigationEnabled": .navigationEnabled,
        "menuSearchDisabledApps": .menuSearchDisabledApps,
        "menuSearchShowsAppleMenu": .menuSearchShowsAppleMenu,
        "windowManagementEnabled": .windowManagementEnabled,
        "windowManagementShowInLauncher": .windowManagementShowInLauncher,
        "windowGap": .windowGap,
        "windowCycle": .windowCycle,
        "windowLayoutsShowInLauncher": .windowLayoutsShowInLauncher,
        "windowRoomsShowInLauncher": .windowRoomsShowInLauncher,
        "quicklinksEnabled": .quicklinksEnabled,
        "quicklinksShowInLauncher": .quicklinksShowInLauncher,
        "quicklinkOpensNewWindow": .quicklinkOpensNewWindow,
        "quicklinkPassesSelectedText": .quicklinkPassesSelectedText,
        "quicklinkConfirmsBeforeDelete": .quicklinkConfirmsBeforeDelete,
        "appleShortcutsEnabled": .appleShortcutsEnabled,
        "extensionsShowInLauncher": .extensionsShowInLauncher,
        "calendarShowInLauncher": .calendarShowInLauncher,
        "calendarLauncherLimit": .calendarLauncherLimit,
        "calendarSpan": .calendarSpan,
        "joinWindowMinutes": .joinWindowMinutes,
        "autoJoinConfirms": .autoJoinConfirms,
        "autoJoinNamedProvidersOnly": .autoJoinNamedProvidersOnly,
        "menuBarEvents": .menuBarEvents,
        "calendarMenuBarDisplay": .calendarMenuBarDisplay,
        "menuBarLinkedEventsOnly": .menuBarLinkedEventsOnly,
        "calendarMenuBarHidesWhenEmpty": .calendarMenuBarHidesWhenEmpty,
        "hideCurrentEvent": .hideCurrentEvent
    ]

    /// The `SettingsData` fields no `AppSettings` key stands behind, and what they read instead.
    static let externallySourced: [String: String] = [
        "launchAtLogin": "Read from LaunchAtLogin, which owns the login item, not UserDefaults."
    ]

    /// Keys kept out of a backup on purpose, each with the reason it has to stay out.
    static let deliberatelyExcluded: [String: String] = [
        AppSettingsKey.dictationEnabled.rawValue:
            "Microphone capture is an opt-in capability on this Mac; a backup must not enable it.",
        AppSettingsKey.dictationMode.rawValue: "Dictation preferences stay local until backup supports them.",
        AppSettingsKey.dictationModel.rawValue: "Downloaded models are local to this Mac.",
        AppSettingsKey.dictationLanguage.rawValue:
            "Dictation preferences stay local until backup supports them.",
        AppSettingsKey.dictationMicrophone.rawValue: "Names a microphone attached to this Mac.",
        AppSettingsKey.dictationDestination.rawValue:
            "An import must not change where dictated text is sent.",
        AppSettingsKey.dictationAdaptsCapitalization.rawValue:
            "Dictation preferences stay local until backup supports them.",
        AppSettingsKey.dictationLiveInsertion.rawValue:
            "Dictation preferences stay local until backup supports them.",
        AppSettingsKey.dictationPlaysSounds.rawValue:
            "Dictation preferences stay local until backup supports them.",
        AppSettingsKey.dictationIdleRelease.rawValue:
            "Dictation memory use stays a device-local preference.",
        // Fork: Dictation History's settings; its transcripts travel in no backup either.
        AppSettingsKey.dictationHistoryRetention.rawValue:
            "How long transcripts survive is a decision about the text on this Mac, and an import "
            + "must never arrive carrying an instruction to delete it.",
        AppSettingsKey.dictationHistoryVoiceReplies.rawValue:
            "Writes Ask by Voice answers and edited selections to this Mac's disk; an import must "
            + "never start keeping them.",
        AppSettingsKey.dictationHistoryFailedRecordings.rawValue:
            "Writes failed dictations' audio to this Mac's disk, which never leaves it; an import must "
            + "never start keeping recordings or delete the ones kept.",
        AppSettingsKey.clipboardTextSearchEnabled.rawValue:
            "Background OCR is an opt-in processing choice on this Mac; a backup must not enable it.",
        AppSettingsKey.snippetsEnabled.rawValue:
            "Doubles as keyword-expansion consent; an import must not enable keystroke listening.",
        AppSettingsKey.extensionPackageManager.rawValue:
            "Names a tool on this Mac; the machine a backup lands on may not have it.",
        AppSettingsKey.extensionCustomSearchPaths.rawValue:
            "Machine-local toolchain paths; the Mac a backup lands on may not have them, or may have "
            + "something else there.",
        AppSettingsKey.extensionsEnabled.rawValue:
            "Doubles as consent to run third-party JavaScript; an import must not switch it on.",
        AppSettingsKey.extensionsAIEnabled.rawValue:
            "Doubles as consent to let third-party extension code send prompts to an AI model; a "
            + "flag that grants a capability is never carried by a backup.",
        AppSettingsKey.extensionsAIModel.rawValue:
            "Names an external AI destination for prompts written by third-party code; an import "
            + "must not choose one.",
        AppSettingsKey.extensionsAIGrants.rawValue:
            "Says which installed extensions may reach a model on this Mac; an import must never "
            + "grant one.",
        // Fork: a capability like the switch above it, so it is named here rather than mirrored.
        AppSettingsKey.extensionsAIHonorsModels.rawValue:
            "Lets third-party extension code choose which of this Mac's AI connections its prompts "
            + "reach; an import must not widen that.",
        AppSettingsKey.palettePosition.rawValue:
            "Machine-local geometry: every entry names a display this Mac has, and no other one.",
        AppSettingsKey.paletteExpandedCenterDisplays.rawValue:
            "Machine-local geometry: every entry names a display this Mac has, and no other one.",
        AppSettingsKey.autoSwitchInputSource.rawValue:
            "Names a keyboard input source installed on this Mac; another Mac may not have it.",
        AppSettingsKey.meetingBrowser.rawValue:
            "Names a browser installed on this Mac; another Mac may not have it.",
        AppSettingsKey.calendarEnabled.rawValue:
            "Doubles as consent to read your calendar; an import must not grant calendar access.",
        AppSettingsKey.autoJoinMeetings.rawValue:
            "Arms the app to open meeting links unattended; an import must not switch that on.",
        AppSettingsKey.cameraPreview.rawValue:
            "Turns the camera on before a meeting; an import must not grant that.",
        AppSettingsKey.aiEnabled.rawValue:
            "No other AI setting travels in a backup, so an import would arm a feature it cannot "
            + "configure.",
        AppSettingsKey.aiInstalledProviders.rawValue:
            "Installed commands and their accounts belong to this Mac; an import must not enable "
            + "their discovery on another one.",
        AppSettingsKey.aiConnections.rawValue:
            "AI connection metadata stays on the Mac with the Keychain credentials it describes.",
        AppSettingsKey.aiDefaultModel.rawValue:
            "The default model names an external AI destination; importing must not choose one.",
        AppSettingsKey.aiWebSearch.rawValue:
            "Whether prompts may reach a search engine is a choice each Mac makes for itself.",
        AppSettingsKey.aiWebSearchEngines.rawValue:
            "Names the search engines this Mac sends queries to, and a SearXNG address on its own "
            + "network; an import must not choose where prompts go.",
        AppSettingsKey.aiChoices.rawValue:
            "Changes the instructions every turn carries, and no other AI setting travels.",
        AppSettingsKey.aiSystemPrompt.rawValue:
            "Standing instructions to a model are the one AI setting that changes every answer; an "
            + "import must not carry them onto another Mac unseen.",
        AppSettingsKey.aiSystemPromptEnabled.rawValue:
            "Governs whether a turn carries standing instructions at all, so it changes every answer "
            + "the same way the prompt it gates does.",
        AppSettingsKey.aiRetention.rawValue:
            "How long conversations survive is a decision about the chats on this Mac, and an import "
            + "must never arrive carrying an instruction to delete them.",
        AppSettingsKey.aiOpensTo.rawValue:
            "Whether chat reopens on an existing conversation depends on the history this Mac holds, "
            + "which no other Mac has.",
        AppSettingsKey.aiNewChatAfter.rawValue:
            "Paces the same decision as the setting it accompanies, against conversations that stay "
            + "on the Mac that had them.",
        AppSettingsKey.aiToolRounds.rawValue:
            "Decides how much a tool-driven reply may spend on this Mac's own connections; no other "
            + "AI setting travels, and an import must not raise a spending limit unasked.",
        AppSettingsKey.aiShownModels.rawValue:
            "Names the models of this Mac's own installed tools and connections, which another Mac "
            + "may not have.",
        AppSettingsKey.aiDisabledRoutes.rawValue:
            "Names this Mac's own API connections and on-device model, which travel in no backup.",
        AppSettingsKey.aiInstalledOverrides.rawValue:
            "Names a command to run and the variables to run it with; an import must never decide "
            + "which program this Mac launches.",
        // Fork: Quick AI's agent.
        AppSettingsKey.aiQuickAIAgent.rawValue:
            "Names an agent on this Mac that Quick AI's chats run as, with its tools and folder; "
            + "agents never travel in a backup.",
        // Fork: AI Chat's agent for new chats.
        AppSettingsKey.aiChatAgent.rawValue:
            "Names an agent on this Mac that AI Chat's new chats start with, with its tools, folder "
            + "and command; agents never travel in a backup.",
        // Fork: AI Chat's auto-archive and finish notifications.
        AppSettingsKey.aiChatAutoArchive.rawValue:
            "Archives chats on this Mac as they idle; an import must never arrive carrying an "
            + "instruction to move the chats this Mac holds.",
        AppSettingsKey.aiChatFinishNotifications.rawValue:
            "Asks macOS for notification permission when it is turned on; an import must not ask.",
        AppSettingsKey.mcpEnabled.rawValue:
            "Doubles as consent to run third-party MCP servers, one of which is a local process; a "
            + "flag that grants a capability is never carried by a backup.",
        AppSettingsKey.mcpServers.rawValue:
            "An MCP server is a source of executable code and a destination for chat context, and "
            + "it is meaningless without the machine-local Keychain secrets it describes.",
        AppSettingsKey.quickActionsEnabled.rawValue:
            "Grants keystroke delivery into other apps through the Accessibility permission, and a "
            + "flag that grants a capability is never carried by a backup.",
        AppSettingsKey.screenAwarenessEnabled.rawValue:
            "Lets a shortcut read whatever window is frontmost into an AI chat through the "
            + "Accessibility permission; a flag that grants a capability is never carried by a backup.",
        AppSettingsKey.screenAwarenessScreenshot.rawValue:
            "Sends a picture of the frontmost window to an AI destination; an import must not decide "
            + "that this Mac's screen leaves it.",
        AppSettingsKey.screenAwarenessDestination.rawValue:
            "Only means something beside screenAwarenessEnabled, which never travels in a backup.",
        AppSettingsKey.screenAwarenessShortcutOffered.rawValue:
            "Records that this Mac was offered a gesture; shortcuts never travel, so neither does it.",
        AppSettingsKey.voiceCloudDictation.rawValue:
            "Sends recordings from this Mac's microphone to an AI destination; a flag that grants a "
            + "capability is never carried by a backup.",
        AppSettingsKey.voiceDictationModel.rawValue:
            "Names an external AI destination for recorded speech; an import must not choose one.",
        AppSettingsKey.voiceDictationRewriteModel.rawValue:
            "Only means something beside the Voice AI switches, which never travel in a backup.",
        AppSettingsKey.voiceDictationRewriteEffort.rawValue:
            "Only means something beside the Voice AI switches, which never travel in a backup.",
        AppSettingsKey.voiceDictationCleanup.rawValue:
            "Only means something beside the Voice AI switches, which never travel in a backup.",
        AppSettingsKey.voiceVocabulary.rawValue:
            "Only means something beside the Voice AI switches, which never travel in a backup.",
        AppSettingsKey.voiceLocalCleanup.rawValue:
            "Sends on-device transcripts to an AI destination; a flag that grants a capability is "
            + "never carried by a backup.",
        AppSettingsKey.voiceLocalCleanupModel.rawValue:
            "Names an external AI destination for dictated text; an import must not choose one.",
        AppSettingsKey.voiceDictationModes.rawValue:
            "Only means something beside the Voice AI switches, which never travel in a backup.",
        // Fork: cloud dictation's languages and app context.
        AppSettingsKey.voiceDictationLanguages.rawValue:
            "Only means something beside the Voice AI switches, which never travel in a backup.",
        AppSettingsKey.voiceDictationAppContext.rawValue:
            "Sends the front app's name and window title, and may send its picture, to an AI "
            + "destination; an import must not decide that this Mac's screen leaves it.",
        AppSettingsKey.voiceAskEnabled.rawValue:
            "Sends recordings from this Mac's microphone, with the window in front, to an AI "
            + "destination; a flag that grants a capability is never carried by a backup.",
        AppSettingsKey.voiceAskMode.rawValue:
            "Only means something beside the Voice AI switches, which never travel in a backup.",
        AppSettingsKey.voiceAskModel.rawValue:
            "Names an external AI destination for recorded speech; an import must not choose one.",
        AppSettingsKey.voiceAskAgent.rawValue:
            "Names an agent on this Mac that a spoken request runs as; agents never travel in a backup.",
        // Fork: Live Voice real-time conversation settings.
        AppSettingsKey.liveVoiceEnabled.rawValue:
            "Streams microphone audio to an AI connection in real time; a flag that grants a "
            + "capability is never carried by a backup.",
        AppSettingsKey.liveVoiceModel.rawValue:
            "Names an external AI destination for real-time speech; an import must not choose one.",
        AppSettingsKey.liveVoiceVoice.rawValue:
            "Only means something beside the Live Voice switch, which never travels in a backup.",
        AppSettingsKey.liveVoiceAgent.rawValue:
            "Names an agent on this Mac that Live Voice runs as; agents never travel in a backup.",
        AppSettingsKey.liveVoiceScreenMode.rawValue:
            "Controls whether Live Voice asks to share screenshots; an import must not decide that.",
        AppSettingsKey.liveVoiceLocatorModel.rawValue:
            "Names an external vision model for screen pointing; an import must not choose one.",
        AppSettingsKey.liveVoiceAudioMode.rawValue:
            "Only means something beside the Live Voice switch, which never travels in a backup.",
        AppSettingsKey.liveVoiceEffort.rawValue:
            "Only means something beside the Live Voice switch, which never travels in a backup.",
        AppSettingsKey.liveVoiceLanguage.rawValue:
            "Only means something beside the Live Voice switch, which never travels in a backup.",
        AppSettingsKey.agentSessionsEnabled.rawValue:
            "Belongs to the AI pane, none of whose settings travel; it reads this Mac's own agent histories.",
        AppSettingsKey.agentSessionsTerminal.rawValue:
            "Names a terminal installed on this Mac; another Mac may not have it.",
        AppSettingsKey.agentStatusMenuBar.rawValue:
            "Only means something beside live status, which is installed per Mac and never travels.",
        // Fork: Agent Sessions' folder overrides.
        AppSettingsKey.agentSessionsClaudeFolder.rawValue:
            "Names a folder on this Mac; another Mac may keep Claude Code's history elsewhere.",
        AppSettingsKey.agentSessionsCodexFolder.rawValue:
            "Names a folder on this Mac; another Mac may keep Codex's history elsewhere.",
        AppSettingsKey.quickActionModel.rawValue:
            "Names an external AI destination for text taken from whatever app is frontmost; an "
            + "import must not choose one.",
        AppSettingsKey.quickActionModelOverrides.rawValue:
            "Sends one action's text to its own AI destination, some keyed by actions that exist only "
            + "on the Mac that made them.",
        AppSettingsKey.quickActionPreviews.rawValue:
            "Says which actions may rewrite a document without showing the result first, which is a "
            + "decision each Mac makes about its own text.",
        AppSettingsKey.quickActionInstructions.rawValue:
            "Custom model instructions change transformed results and must not move unseen.",
        AppSettingsKey.quickActionLanguage.rawValue:
            "Follows the language the person at this Mac reads, not the one who wrote the backup.",
        AppSettingsKey.snippetsFolder.rawValue:
            "Names a folder on this Mac; the one a backup lands on may not have it.",
        AppSettingsKey.notesFolder.rawValue:
            "Names a folder on this Mac; the one a backup lands on may not have it.",
        AppSettingsKey.settingsFileEnabled.rawValue:
            "Lets a file on this Mac change its settings; an import must not hand that to another."
    ]
}
