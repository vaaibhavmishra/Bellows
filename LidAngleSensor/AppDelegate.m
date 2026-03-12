//
//  AppDelegate.m
//  Hingemonium
//
//  Created by Pranav Gawai on 2025-10-20.
//

#import "AppDelegate.h"
#import <CoreGraphics/CoreGraphics.h>

static NSString * const kAppName = @"Bellows";

const int kKeyToMidiNote[] = {
    // Bottom row (mostly white keys)
    ['m'] = 48, [','] = 50, ['.'] = 52, ['/'] = 53,
    // Middle row (mostly white keys)
    ['j'] = 55, ['k'] = 57, ['l'] = 59, [';'] = 60, ['\''] = 62,
    // Top row (mostly black keys)
    ['u'] = 49, ['i'] = 51, ['o'] = 54, ['p'] = 56, ['['] = 58, [']'] = 61
};

@interface AppDelegate ()

- (NSTextField *)createLabel:(NSString *)text
                        size:(CGFloat)size
                      weight:(NSFontWeight)weight
                       color:(NSColor *)color;
- (NSView *)createPanelWithColor:(NSColor *)backgroundColor;
- (void)stylePopUpButton:(NSPopUpButton *)popUpButton;
- (void)styleSwitch:(NSButton *)toggle;
- (void)styleWhiteKey:(NSButton *)button;
- (void)styleBlackKey:(NSButton *)button;
- (void)decorateBackgroundInView:(NSView *)contentView;
- (void)applyBrandingToMainMenu;

@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification {
    NSRect frame = NSMakeRect(0, 0, 1080, 720);
    self.window = [[NSWindow alloc] initWithContentRect:frame
                                              styleMask:(NSWindowStyleMaskTitled |
                                                         NSWindowStyleMaskClosable |
                                                         NSWindowStyleMaskMiniaturizable |
                                                         NSWindowStyleMaskResizable)
                                                backing:NSBackingStoreBuffered
                                                  defer:NO];
    self.window.title = kAppName;
    self.window.minSize = NSMakeSize(980, 680);
    [self.window center];

    NSView *contentView = self.window.contentView;
    contentView.wantsLayer = YES;

    self.backgroundView = [[NSView alloc] initWithFrame:contentView.bounds];
    self.backgroundView.translatesAutoresizingMaskIntoConstraints = NO;
    self.backgroundView.wantsLayer = YES;

    CAGradientLayer *backgroundGradient = [CAGradientLayer layer];
    backgroundGradient.colors = @[
        (id)[NSColor colorWithCalibratedRed:0.09 green:0.07 blue:0.06 alpha:1.0].CGColor,
        (id)[NSColor colorWithCalibratedRed:0.20 green:0.11 blue:0.07 alpha:1.0].CGColor,
        (id)[NSColor colorWithCalibratedRed:0.37 green:0.19 blue:0.10 alpha:1.0].CGColor
    ];
    backgroundGradient.startPoint = CGPointMake(0.0, 1.0);
    backgroundGradient.endPoint = CGPointMake(1.0, 0.0);
    self.backgroundView.layer = backgroundGradient;

    [contentView addSubview:self.backgroundView];
    [NSLayoutConstraint activateConstraints:@[
        [self.backgroundView.topAnchor constraintEqualToAnchor:contentView.topAnchor],
        [self.backgroundView.bottomAnchor constraintEqualToAnchor:contentView.bottomAnchor],
        [self.backgroundView.leadingAnchor constraintEqualToAnchor:contentView.leadingAnchor],
        [self.backgroundView.trailingAnchor constraintEqualToAnchor:contentView.trailingAnchor]
    ]];

    [self decorateBackgroundInView:contentView];

    NSView *heroPanel = [self createPanelWithColor:[NSColor colorWithCalibratedRed:0.15 green:0.09 blue:0.07 alpha:0.72]];
    NSView *controlPanel = [self createPanelWithColor:[NSColor colorWithCalibratedRed:0.23 green:0.14 blue:0.09 alpha:0.80]];
    NSView *keyboardPanel = [self createPanelWithColor:[NSColor colorWithCalibratedRed:0.16 green:0.10 blue:0.08 alpha:0.78]];

    [contentView addSubview:heroPanel];
    [contentView addSubview:controlPanel];
    [contentView addSubview:keyboardPanel];

    NSTextField *eyebrowField = [self createLabel:@"LID-POWERED HARMONIUM"
                                             size:12.0
                                           weight:NSFontWeightSemibold
                                            color:[NSColor colorWithCalibratedRed:1.0 green:0.84 blue:0.63 alpha:0.92]];
    eyebrowField.alignment = NSTextAlignmentLeft;

    self.titleField = [self createLabel:kAppName
                                   size:42.0
                                 weight:NSFontWeightBold
                                  color:[NSColor colorWithCalibratedWhite:0.99 alpha:1.0]];
    self.titleField.alignment = NSTextAlignmentLeft;

    NSTextField *subtitleField = [self createLabel:@"Pump the bellows with your MacBook hinge and play a stage-ready harmonium from the keyboard."
                                                size:15.0
                                              weight:NSFontWeightRegular
                                               color:[NSColor colorWithCalibratedWhite:0.94 alpha:0.82]];
    subtitleField.alignment = NSTextAlignmentLeft;
    subtitleField.lineBreakMode = NSLineBreakByWordWrapping;
    subtitleField.maximumNumberOfLines = 2;

    self.angleField = [self createLabel:@"Bellows pressure 0%"
                                   size:22.0
                                 weight:NSFontWeightSemibold
                                  color:[NSColor colorWithCalibratedRed:1.0 green:0.91 blue:0.76 alpha:1.0]];
    self.angleField.font = [NSFont monospacedDigitSystemFontOfSize:22.0 weight:NSFontWeightSemibold];
    self.angleField.alignment = NSTextAlignmentRight;

    NSTextField *sensorField = [self createLabel:@"Real-time air feed"
                                            size:13.0
                                          weight:NSFontWeightRegular
                                           color:[NSColor colorWithCalibratedWhite:0.96 alpha:0.66]];
    sensorField.alignment = NSTextAlignmentRight;

    [heroPanel addSubview:eyebrowField];
    [heroPanel addSubview:self.titleField];
    [heroPanel addSubview:subtitleField];
    [heroPanel addSubview:self.angleField];
    [heroPanel addSubview:sensorField];

    NSTextField *controlsTitle = [self createLabel:@"Performance Controls"
                                              size:18.0
                                            weight:NSFontWeightSemibold
                                             color:[NSColor colorWithCalibratedWhite:0.99 alpha:0.96]];
    controlsTitle.alignment = NSTextAlignmentLeft;
    [controlPanel addSubview:controlsTitle];

    NSTextField *scaleLabel = [self createLabel:@"Scale"
                                           size:12.0
                                         weight:NSFontWeightSemibold
                                          color:[NSColor colorWithCalibratedWhite:0.97 alpha:0.70]];
    scaleLabel.alignment = NSTextAlignmentLeft;
    self.scalePopUp = [[NSPopUpButton alloc] initWithFrame:NSZeroRect pullsDown:NO];
    [self stylePopUpButton:self.scalePopUp];

    NSTextField *toneLabel = [self createLabel:@"Tone"
                                          size:12.0
                                        weight:NSFontWeightSemibold
                                         color:[NSColor colorWithCalibratedWhite:0.97 alpha:0.70]];
    toneLabel.alignment = NSTextAlignmentLeft;
    self.tonePopUp = [[NSPopUpButton alloc] initWithFrame:NSZeroRect pullsDown:NO];
    [self stylePopUpButton:self.tonePopUp];
    [self.tonePopUp addItemsWithTitles:@[@"Warm", @"Bright", @"Vintage"]];

    NSTextField *namingLabel = [self createLabel:@"Notation"
                                            size:12.0
                                          weight:NSFontWeightSemibold
                                           color:[NSColor colorWithCalibratedWhite:0.97 alpha:0.70]];
    namingLabel.alignment = NSTextAlignmentLeft;
    self.namingPopUp = [[NSPopUpButton alloc] initWithFrame:NSZeroRect pullsDown:NO];
    [self stylePopUpButton:self.namingPopUp];
    [self.namingPopUp addItemsWithTitles:@[@"Western", @"Sargam"]];
    [self.namingPopUp setTarget:self];
    [self.namingPopUp setAction:@selector(namingModeChanged:)];

    [controlPanel addSubview:scaleLabel];
    [controlPanel addSubview:self.scalePopUp];
    [controlPanel addSubview:toneLabel];
    [controlPanel addSubview:self.tonePopUp];
    [controlPanel addSubview:namingLabel];
    [controlPanel addSubview:self.namingPopUp];

    NSView *airMeterPanel = [self createPanelWithColor:[NSColor colorWithCalibratedRed:0.31 green:0.18 blue:0.10 alpha:0.86]];
    [controlPanel addSubview:airMeterPanel];

    NSTextField *airMeterTitle = [self createLabel:@"Bellows"
                                              size:16.0
                                            weight:NSFontWeightSemibold
                                             color:[NSColor colorWithCalibratedWhite:0.99 alpha:0.96]];
    airMeterTitle.alignment = NSTextAlignmentLeft;

    self.maxAirSwitch = [[NSButton alloc] initWithFrame:NSZeroRect];
    [self styleSwitch:self.maxAirSwitch];
    [self.maxAirSwitch setTarget:self];
    [self.maxAirSwitch setAction:@selector(maxAirToggled:)];

    self.airBar = [[NSProgressIndicator alloc] initWithFrame:NSZeroRect];
    self.airBar.translatesAutoresizingMaskIntoConstraints = NO;
    self.airBar.minValue = 0;
    self.airBar.maxValue = 100;
    self.airBar.doubleValue = 0;
    self.airBar.indeterminate = NO;
    self.airBar.style = NSProgressIndicatorStyleBar;

    self.legendField = [self createLabel:@"Preparing keyboard map..."
                                    size:13.0
                                  weight:NSFontWeightRegular
                                   color:[NSColor colorWithCalibratedWhite:0.95 alpha:0.82]];
    self.legendField.alignment = NSTextAlignmentLeft;
    self.legendField.lineBreakMode = NSLineBreakByWordWrapping;
    self.legendField.maximumNumberOfLines = 3;

    [airMeterPanel addSubview:airMeterTitle];
    [airMeterPanel addSubview:self.maxAirSwitch];
    [airMeterPanel addSubview:self.airBar];
    [airMeterPanel addSubview:self.legendField];

    NSTextField *keyboardTitle = [self createLabel:@"Keyboard Deck"
                                              size:18.0
                                            weight:NSFontWeightSemibold
                                             color:[NSColor colorWithCalibratedWhite:0.99 alpha:0.96]];
    keyboardTitle.alignment = NSTextAlignmentLeft;

    NSTextField *keyboardHint = [self createLabel:@"Use the right-hand cluster (M, ,, ., / for lower keys; J, K, L, ;, ' for upper white keys; U, I, O, P, [ for black keys)."
                                               size:13.0
                                             weight:NSFontWeightRegular
                                              color:[NSColor colorWithCalibratedWhite:0.96 alpha:0.70]];
    keyboardHint.alignment = NSTextAlignmentLeft;
    keyboardHint.lineBreakMode = NSLineBreakByWordWrapping;
    keyboardHint.maximumNumberOfLines = 2;

    [keyboardPanel addSubview:keyboardTitle];
    [keyboardPanel addSubview:keyboardHint];

    NSView *keyboardContainer = [[NSView alloc] initWithFrame:NSZeroRect];
    keyboardContainer.translatesAutoresizingMaskIntoConstraints = NO;
    [keyboardPanel addSubview:keyboardContainer];

    self.keyButtons = [NSMutableArray array];
    
    NSArray<NSString *> *whiteKeys = @[@"M", @",", @".", @"/", @"J", @"K", @"L", @";", @"'"];
    NSArray<NSString *> *blackKeys = @[@"U", @"I", @"", @"O", @"P", @"[", @"", @"]"];
    
    CGFloat whiteKeyWidth = 60.0;
    CGFloat whiteKeyHeight = 160.0;
    CGFloat blackKeyWidth = 36.0;
    CGFloat blackKeyHeight = 100.0;
    CGFloat keySpacing = 4.0;
    
    // Create white keys
    for (int i = 0; i < whiteKeys.count; i++) {
        NSButton *whiteBtn = [[NSButton alloc] initWithFrame:NSMakeRect(i * (whiteKeyWidth + keySpacing), 0, whiteKeyWidth, whiteKeyHeight)];
        [self styleWhiteKey:whiteBtn];
        whiteBtn.title = whiteKeys[i];
        [keyboardContainer addSubview:whiteBtn];
        [self.keyButtons addObject:whiteBtn];
    }
    
    // Create black keys (they overlap)
    for (int i = 0; i < blackKeys.count; i++) {
        if (blackKeys[i].length == 0) continue; // Skip gaps (between E-F and B-C)
        
        CGFloat xPos = (i * (whiteKeyWidth + keySpacing)) + whiteKeyWidth - (blackKeyWidth / 2.0) + (keySpacing / 2.0);
        NSButton *blackBtn = [[NSButton alloc] initWithFrame:NSMakeRect(xPos, whiteKeyHeight - blackKeyHeight, blackKeyWidth, blackKeyHeight)];
        [self styleBlackKey:blackBtn];
        blackBtn.title = blackKeys[i];
        // Ensure black keys are on top
        [keyboardContainer addSubview:blackBtn positioned:NSWindowAbove relativeTo:nil];
        [self.keyButtons addObject:blackBtn];
    }

    self.keyView = [[KeyCaptureView alloc] initWithFrame:NSZeroRect];
    self.keyView.delegate = self;
    self.keyView.translatesAutoresizingMaskIntoConstraints = NO;
    self.keyView.hidden = YES;
    [contentView addSubview:self.keyView];

    CGFloat totalKeyboardWidth = (whiteKeys.count * whiteKeyWidth) + ((whiteKeys.count - 1) * keySpacing);

    [NSLayoutConstraint activateConstraints:@[
        [heroPanel.topAnchor constraintEqualToAnchor:contentView.topAnchor constant:28.0],
        [heroPanel.leadingAnchor constraintEqualToAnchor:contentView.leadingAnchor constant:26.0],
        [heroPanel.trailingAnchor constraintEqualToAnchor:contentView.trailingAnchor constant:-26.0],
        [heroPanel.heightAnchor constraintEqualToConstant:176.0],

        [controlPanel.topAnchor constraintEqualToAnchor:heroPanel.bottomAnchor constant:18.0],
        [controlPanel.leadingAnchor constraintEqualToAnchor:contentView.leadingAnchor constant:26.0],
        [controlPanel.trailingAnchor constraintEqualToAnchor:contentView.trailingAnchor constant:-26.0],
        [controlPanel.heightAnchor constraintEqualToConstant:220.0],

        [keyboardPanel.topAnchor constraintEqualToAnchor:controlPanel.bottomAnchor constant:18.0],
        [keyboardPanel.leadingAnchor constraintEqualToAnchor:contentView.leadingAnchor constant:26.0],
        [keyboardPanel.trailingAnchor constraintEqualToAnchor:contentView.trailingAnchor constant:-26.0],
        [keyboardPanel.bottomAnchor constraintEqualToAnchor:contentView.bottomAnchor constant:-26.0],

        [eyebrowField.topAnchor constraintEqualToAnchor:heroPanel.topAnchor constant:22.0],
        [eyebrowField.leadingAnchor constraintEqualToAnchor:heroPanel.leadingAnchor constant:24.0],

        [self.titleField.topAnchor constraintEqualToAnchor:eyebrowField.bottomAnchor constant:10.0],
        [self.titleField.leadingAnchor constraintEqualToAnchor:heroPanel.leadingAnchor constant:24.0],
        [self.titleField.trailingAnchor constraintLessThanOrEqualToAnchor:self.angleField.leadingAnchor constant:-20.0],

        [subtitleField.topAnchor constraintEqualToAnchor:self.titleField.bottomAnchor constant:8.0],
        [subtitleField.leadingAnchor constraintEqualToAnchor:heroPanel.leadingAnchor constant:24.0],
        [subtitleField.trailingAnchor constraintEqualToAnchor:heroPanel.trailingAnchor constant:-250.0],

        [self.angleField.topAnchor constraintEqualToAnchor:heroPanel.topAnchor constant:56.0],
        [self.angleField.trailingAnchor constraintEqualToAnchor:heroPanel.trailingAnchor constant:-24.0],

        [sensorField.topAnchor constraintEqualToAnchor:self.angleField.bottomAnchor constant:6.0],
        [sensorField.trailingAnchor constraintEqualToAnchor:heroPanel.trailingAnchor constant:-24.0],

        [controlsTitle.topAnchor constraintEqualToAnchor:controlPanel.topAnchor constant:18.0],
        [controlsTitle.leadingAnchor constraintEqualToAnchor:controlPanel.leadingAnchor constant:20.0],

        [scaleLabel.topAnchor constraintEqualToAnchor:controlsTitle.bottomAnchor constant:20.0],
        [scaleLabel.leadingAnchor constraintEqualToAnchor:controlPanel.leadingAnchor constant:20.0],
        [scaleLabel.widthAnchor constraintEqualToConstant:150.0],

        [self.scalePopUp.topAnchor constraintEqualToAnchor:scaleLabel.bottomAnchor constant:8.0],
        [self.scalePopUp.leadingAnchor constraintEqualToAnchor:controlPanel.leadingAnchor constant:20.0],
        [self.scalePopUp.widthAnchor constraintEqualToConstant:240.0],
        [self.scalePopUp.heightAnchor constraintEqualToConstant:36.0],

        [toneLabel.topAnchor constraintEqualToAnchor:controlsTitle.bottomAnchor constant:20.0],
        [toneLabel.leadingAnchor constraintEqualToAnchor:self.scalePopUp.trailingAnchor constant:24.0],
        [toneLabel.widthAnchor constraintEqualToConstant:120.0],

        [self.tonePopUp.topAnchor constraintEqualToAnchor:toneLabel.bottomAnchor constant:8.0],
        [self.tonePopUp.leadingAnchor constraintEqualToAnchor:self.scalePopUp.trailingAnchor constant:24.0],
        [self.tonePopUp.widthAnchor constraintEqualToConstant:170.0],
        [self.tonePopUp.heightAnchor constraintEqualToConstant:36.0],

        [namingLabel.topAnchor constraintEqualToAnchor:controlsTitle.bottomAnchor constant:20.0],
        [namingLabel.leadingAnchor constraintEqualToAnchor:self.tonePopUp.trailingAnchor constant:24.0],
        [namingLabel.widthAnchor constraintEqualToConstant:120.0],

        [self.namingPopUp.topAnchor constraintEqualToAnchor:namingLabel.bottomAnchor constant:8.0],
        [self.namingPopUp.leadingAnchor constraintEqualToAnchor:self.tonePopUp.trailingAnchor constant:24.0],
        [self.namingPopUp.widthAnchor constraintEqualToConstant:170.0],
        [self.namingPopUp.heightAnchor constraintEqualToConstant:36.0],

        [airMeterPanel.topAnchor constraintEqualToAnchor:self.scalePopUp.bottomAnchor constant:22.0],
        [airMeterPanel.leadingAnchor constraintEqualToAnchor:controlPanel.leadingAnchor constant:20.0],
        [airMeterPanel.trailingAnchor constraintEqualToAnchor:controlPanel.trailingAnchor constant:-20.0],
        [airMeterPanel.bottomAnchor constraintEqualToAnchor:controlPanel.bottomAnchor constant:-20.0],

        [airMeterTitle.topAnchor constraintEqualToAnchor:airMeterPanel.topAnchor constant:16.0],
        [airMeterTitle.leadingAnchor constraintEqualToAnchor:airMeterPanel.leadingAnchor constant:16.0],

        [self.maxAirSwitch.centerYAnchor constraintEqualToAnchor:airMeterTitle.centerYAnchor],
        [self.maxAirSwitch.trailingAnchor constraintEqualToAnchor:airMeterPanel.trailingAnchor constant:-16.0],

        [self.airBar.topAnchor constraintEqualToAnchor:airMeterTitle.bottomAnchor constant:16.0],
        [self.airBar.leadingAnchor constraintEqualToAnchor:airMeterPanel.leadingAnchor constant:16.0],
        [self.airBar.trailingAnchor constraintEqualToAnchor:airMeterPanel.trailingAnchor constant:-16.0],
        [self.airBar.heightAnchor constraintEqualToConstant:14.0],

        [self.legendField.topAnchor constraintEqualToAnchor:self.airBar.bottomAnchor constant:12.0],
        [self.legendField.leadingAnchor constraintEqualToAnchor:airMeterPanel.leadingAnchor constant:16.0],
        [self.legendField.trailingAnchor constraintEqualToAnchor:airMeterPanel.trailingAnchor constant:-16.0],

        [keyboardTitle.topAnchor constraintEqualToAnchor:keyboardPanel.topAnchor constant:18.0],
        [keyboardTitle.leadingAnchor constraintEqualToAnchor:keyboardPanel.leadingAnchor constant:20.0],

        [keyboardHint.topAnchor constraintEqualToAnchor:keyboardTitle.bottomAnchor constant:6.0],
        [keyboardHint.leadingAnchor constraintEqualToAnchor:keyboardPanel.leadingAnchor constant:20.0],
        [keyboardHint.trailingAnchor constraintEqualToAnchor:keyboardPanel.trailingAnchor constant:-20.0],

        [keyboardContainer.topAnchor constraintEqualToAnchor:keyboardHint.bottomAnchor constant:20.0],
        [keyboardContainer.centerXAnchor constraintEqualToAnchor:keyboardPanel.centerXAnchor],
        [keyboardContainer.widthAnchor constraintEqualToConstant:totalKeyboardWidth],
        [keyboardContainer.heightAnchor constraintEqualToConstant:whiteKeyHeight],

        [self.keyView.topAnchor constraintEqualToAnchor:contentView.topAnchor],
        [self.keyView.leadingAnchor constraintEqualToAnchor:contentView.leadingAnchor],
        [self.keyView.widthAnchor constraintEqualToConstant:1.0],
        [self.keyView.heightAnchor constraintEqualToConstant:1.0]
    ]];

    self.harmoniumEngine = [[HarmoniumAudioEngine alloc] init];
    [self.harmoniumEngine startEngine];

    self.lidSensor = [[LidAngleSensor alloc] init];

    [self setupScales];

    self.lastLidAngle = -1.0;
    self.lastUpdateTime = CACurrentMediaTime();
    self.airPressure = 0.0;
    self.currentNamingMode = NoteNamingModeWestern;
    [self.namingPopUp selectItemAtIndex:0];

    [self stylePopUpButton:self.scalePopUp];
    [self stylePopUpButton:self.tonePopUp];
    [self stylePopUpButton:self.namingPopUp];

    [self updateLegend];

    self.updateTimer = [NSTimer scheduledTimerWithTimeInterval:0.02
                                                        target:self
                                                      selector:@selector(update)
                                                      userInfo:nil
                                                       repeats:YES];

    [self applyBrandingToMainMenu];

    [self.window makeKeyAndOrderFront:nil];
    [self.window makeFirstResponder:self.keyView];
}

#pragma mark - UI Helpers

- (NSTextField *)createLabel:(NSString *)text
                        size:(CGFloat)size
                      weight:(NSFontWeight)weight
                       color:(NSColor *)color {
    NSTextField *label = [[NSTextField alloc] initWithFrame:NSZeroRect];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.stringValue = text;
    label.editable = NO;
    label.bezeled = NO;
    label.bordered = NO;
    label.drawsBackground = NO;
    label.selectable = NO;
    label.usesSingleLineMode = NO;
    label.textColor = color;
    label.font = [NSFont systemFontOfSize:size weight:weight];
    return label;
}

- (NSView *)createPanelWithColor:(NSColor *)backgroundColor {
    NSView *panel = [[NSView alloc] initWithFrame:NSZeroRect];
    panel.translatesAutoresizingMaskIntoConstraints = NO;
    panel.wantsLayer = YES;
    panel.layer.backgroundColor = backgroundColor.CGColor;
    panel.layer.cornerRadius = 24.0;
    panel.layer.borderWidth = 1.0;
    panel.layer.borderColor = [NSColor colorWithCalibratedWhite:1.0 alpha:0.12].CGColor;
    panel.layer.shadowColor = [NSColor blackColor].CGColor;
    panel.layer.shadowOpacity = 0.25;
    panel.layer.shadowRadius = 18.0;
    panel.layer.shadowOffset = NSMakeSize(0.0, -8.0);
    return panel;
}

- (void)stylePopUpButton:(NSPopUpButton *)popUpButton {
    popUpButton.translatesAutoresizingMaskIntoConstraints = NO;
    popUpButton.bordered = NO;
    popUpButton.wantsLayer = YES;
    popUpButton.layer.backgroundColor = [NSColor colorWithCalibratedWhite:1.0 alpha:0.10].CGColor;
    popUpButton.layer.cornerRadius = 12.0;
    popUpButton.layer.borderWidth = 1.0;
    popUpButton.layer.borderColor = [NSColor colorWithCalibratedWhite:1.0 alpha:0.14].CGColor;
    popUpButton.font = [NSFont systemFontOfSize:13.0 weight:NSFontWeightMedium];

    NSDictionary *attributes = @{
        NSForegroundColorAttributeName: [NSColor colorWithCalibratedWhite:0.98 alpha:0.92],
        NSFontAttributeName: [NSFont systemFontOfSize:13.0 weight:NSFontWeightMedium]
    };

    for (NSMenuItem *item in popUpButton.itemArray) {
        item.attributedTitle = [[NSAttributedString alloc] initWithString:item.title attributes:attributes];
    }
}

- (void)styleSwitch:(NSButton *)toggle {
    toggle.translatesAutoresizingMaskIntoConstraints = NO;
    toggle.buttonType = NSButtonTypeSwitch;
    toggle.title = @"Max Air";
    toggle.font = [NSFont systemFontOfSize:13.0 weight:NSFontWeightSemibold];
    NSDictionary *attributes = @{
        NSForegroundColorAttributeName: [NSColor colorWithCalibratedWhite:0.98 alpha:0.90],
        NSFontAttributeName: [NSFont systemFontOfSize:13.0 weight:NSFontWeightSemibold]
    };
    toggle.attributedTitle = [[NSAttributedString alloc] initWithString:@"Max Air" attributes:attributes];
}

- (void)styleWhiteKey:(NSButton *)button {
    button.enabled = NO;
    button.bordered = NO;
    button.wantsLayer = YES;
    button.font = [NSFont monospacedSystemFontOfSize:14.0 weight:NSFontWeightBold];
    button.contentTintColor = [NSColor colorWithCalibratedRed:0.20 green:0.13 blue:0.08 alpha:1.0];
    
    // Position text at bottom of key
    button.alignment = NSTextAlignmentCenter;
    
    button.layer.cornerRadius = 4.0;
    button.layer.backgroundColor = [NSColor colorWithCalibratedRed:0.98 green:0.95 blue:0.90 alpha:1.0].CGColor;
    button.layer.borderColor = [NSColor colorWithCalibratedRed:0.60 green:0.55 blue:0.50 alpha:0.8].CGColor;
    button.layer.borderWidth = 1.0;
    button.layer.shadowColor = [NSColor blackColor].CGColor;
    button.layer.shadowOpacity = 0.15;
    button.layer.shadowRadius = 3.0;
    button.layer.shadowOffset = NSMakeSize(0.0, -2.0);
}

- (void)styleBlackKey:(NSButton *)button {
    button.enabled = NO;
    button.bordered = NO;
    button.wantsLayer = YES;
    button.font = [NSFont monospacedSystemFontOfSize:12.0 weight:NSFontWeightBold];
    button.contentTintColor = [NSColor colorWithCalibratedWhite:0.8 alpha:1.0];
    
    button.layer.cornerRadius = 3.0;
    button.layer.backgroundColor = [NSColor colorWithCalibratedRed:0.15 green:0.12 blue:0.10 alpha:1.0].CGColor;
    button.layer.borderColor = [NSColor blackColor].CGColor;
    button.layer.borderWidth = 1.0;
    button.layer.shadowColor = [NSColor blackColor].CGColor;
    button.layer.shadowOpacity = 0.4;
    button.layer.shadowRadius = 4.0;
    button.layer.shadowOffset = NSMakeSize(0.0, -3.0);
}

- (void)decorateBackgroundInView:(NSView *)contentView {
    NSArray<NSDictionary *> *bubbles = @[
        @{@"x": @(-120.0), @"y": @(40.0), @"size": @(260.0), @"color": [NSColor colorWithCalibratedRed:0.98 green:0.56 blue:0.20 alpha:0.15]},
        @{@"x": @(contentView.bounds.size.width - 240.0), @"y": @(contentView.bounds.size.height - 220.0), @"size": @(220.0), @"color": [NSColor colorWithCalibratedRed:1.0 green:0.83 blue:0.46 alpha:0.10]},
        @{@"x": @(contentView.bounds.size.width - 180.0), @"y": @(120.0), @"size": @(180.0), @"color": [NSColor colorWithCalibratedRed:0.86 green:0.32 blue:0.12 alpha:0.11]}
    ];

    for (NSDictionary *bubble in bubbles) {
        NSView *glow = [[NSView alloc] initWithFrame:NSMakeRect([bubble[@"x"] doubleValue],
                                                                [bubble[@"y"] doubleValue],
                                                                [bubble[@"size"] doubleValue],
                                                                [bubble[@"size"] doubleValue])];
        glow.wantsLayer = YES;
        glow.layer.backgroundColor = ((NSColor *)bubble[@"color"]).CGColor;
        glow.layer.cornerRadius = [bubble[@"size"] doubleValue] / 2.0;
        glow.layer.shadowColor = ((NSColor *)bubble[@"color"]).CGColor;
        glow.layer.shadowOpacity = 0.9;
        glow.layer.shadowRadius = 60.0;
        glow.layer.shadowOffset = NSZeroSize;
        [contentView addSubview:glow positioned:NSWindowBelow relativeTo:nil];
    }
}

- (void)applyBrandingToMainMenu {
    NSMenu *mainMenu = [NSApp mainMenu];
    if (!mainMenu) {
        return;
    }

    NSMenuItem *appMenuItem = mainMenu.itemArray.firstObject;
    if (!appMenuItem) {
        return;
    }

    appMenuItem.title = kAppName;
    NSMenu *appMenu = appMenuItem.submenu;
    appMenu.title = kAppName;

    for (NSMenuItem *item in appMenu.itemArray) {
        if ([item.title hasPrefix:@"About"]) {
            item.title = [NSString stringWithFormat:@"About %@", kAppName];
        } else if ([item.title hasPrefix:@"Hide "]) {
            item.title = [NSString stringWithFormat:@"Hide %@", kAppName];
        } else if ([item.title hasPrefix:@"Quit "]) {
            item.title = [NSString stringWithFormat:@"Quit %@", kAppName];
        }
    }
}

- (void)showAbout:(id)sender {
    NSAlert *alert = [[NSAlert alloc] init];
    alert.messageText = kAppName;
    alert.informativeText = @"A lid-powered digital harmonium for macOS.\n\nPump the hinge like bellows, hold chords from the keyboard, and shape the phrasing in real time.";
    [alert runModal];
}

#pragma mark - Scales and Mapping

- (void)setupScales {
    self.availableScales = @[@"Chromatic", @"Major / Bilaval Thaat", @"Natural Minor", @"Kafi Thaat", @"Bhairavi Thaat", @"Minor Pentatonic"];
    self.scaleNoteMapping = @{
        @"Chromatic":             @[@0, @1, @2, @3, @4, @5, @6, @7, @8, @9, @10, @11],
        @"Major / Bilaval Thaat": @[@0, @2, @4, @5, @7, @9, @11],
        @"Natural Minor":         @[@0, @2, @3, @5, @7, @8, @10],
        @"Kafi Thaat":            @[@0, @2, @3, @5, @7, @9, @10],
        @"Bhairavi Thaat":        @[@0, @1, @3, @5, @7, @8, @10],
        @"Minor Pentatonic":      @[@0, @3, @5, @7, @10]
    };

    [self.scalePopUp addItemsWithTitles:self.availableScales];
    [self.scalePopUp setTarget:self];
    [self.scalePopUp setAction:@selector(scaleChanged:)];
    self.mappedKeys = @[@'m', @',', @'.', @'/', @'j', @'k', @'l', @';', @'\'', @'u', @'i', @'o', @'p', @'[', @']'];
    self.currentNamingMode = NoteNamingModeWestern;
}

- (void)scaleChanged:(id)sender {
    [self updateLegend];
    [self stylePopUpButton:self.scalePopUp];
}

- (void)namingModeChanged:(id)sender {
    self.currentNamingMode = (self.namingPopUp.indexOfSelectedItem == 1) ? NoteNamingModeSargam : NoteNamingModeWestern;
    [self updateLegend];
    [self stylePopUpButton:self.namingPopUp];
}

- (void)maxAirToggled:(id)sender {
}

#pragma mark - Key Events

- (void)keyCaptureView:(KeyCaptureView *)view didReceiveKeyDown:(NSEvent *)event {
    if (event.isARepeat) {
        return;
    }

    NSString *characters = event.charactersIgnoringModifiers.lowercaseString;
    if (characters.length == 0) {
        return;
    }

    char pressedKey = [characters characterAtIndex:0];
    int midi = [self getMidiNoteForKey:pressedKey];
    if (midi > 0) {
        [self.harmoniumEngine playNote:midi];
        [self highlightKeyForMidi:midi down:YES];
    }
}

- (void)keyCaptureView:(KeyCaptureView *)view didReceiveKeyUp:(NSEvent *)event {
    NSString *characters = event.charactersIgnoringModifiers.lowercaseString;
    if (characters.length == 0) {
        return;
    }

    char releasedKey = [characters characterAtIndex:0];
    int midi = [self getMidiNoteForKey:releasedKey];
    if (midi > 0) {
        [self.harmoniumEngine releaseNote:midi];
        [self highlightKeyForMidi:midi down:NO];
    }
}

#pragma mark - Visual Keys

- (void)playVisualForMidi:(int)midiNote {
    [self highlightKeyForMidi:midiNote down:YES];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.15 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self highlightKeyForMidi:midiNote down:NO];
    });
}

- (void)highlightKeyForMidi:(int)midi down:(BOOL)down {
    dispatch_async(dispatch_get_main_queue(), ^{
        NSArray<NSString *> *blackKeyChars = @[@"u", @"i", @"o", @"p", @"[", @"]"];
        
        for (NSButton *button in self.keyButtons) {
            NSString *label = button.title.lowercaseString;
            if (label.length == 0) {
                continue;
            }

            char key = [label characterAtIndex:0];
            int mappedMidi = [self getMidiNoteForKey:key];
            if (mappedMidi != midi) {
                continue;
            }

            if (down) {
                button.layer.backgroundColor = [NSColor colorWithCalibratedRed:1.0 green:0.68 blue:0.27 alpha:1.0].CGColor;
                button.layer.borderColor = [NSColor colorWithCalibratedRed:0.62 green:0.23 blue:0.08 alpha:1.0].CGColor;
                button.contentTintColor = [NSColor colorWithCalibratedWhite:0.16 alpha:1.0];
            } else {
                BOOL isBlackKey = [blackKeyChars containsObject:label];
                if (isBlackKey) {
                    [self styleBlackKey:button];
                } else {
                    [self styleWhiteKey:button];
                }
            }
        }
    });
}

#pragma mark - Update Loop

- (void)update {
    double currentTime = CACurrentMediaTime();
    double dt = currentTime - self.lastUpdateTime;
    if (dt <= 0.0) {
        dt = 0.02;
    }
    if (dt > 0.5) {
        dt = 0.02;
    }

    BOOL sensorAvailable = self.lidSensor.isAvailable;
    double angle = [self.lidSensor lidAngle];

    if (!sensorAvailable && self.maxAirSwitch.state == NSControlStateValueOff) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.angleField.stringValue = @"Bellows sensor unavailable";
            self.airBar.doubleValue = 0.0;
        });
        self.airPressure = 0.0;
        [self.harmoniumEngine updateVolume:(float)self.airPressure];
        self.lastUpdateTime = currentTime;
        return;
    }

    if (self.maxAirSwitch.state == NSControlStateValueOn) {
        self.airPressure = 1.0;
    } else if (angle >= 0.0) {
        if (self.lastLidAngle < 0.0) {
            self.lastLidAngle = angle;
        } else {
            double instantVelocity = fabs(angle - self.lastLidAngle) / dt;
            double pumpFactor = 0.012;
            double smoothedVelocity = pow(instantVelocity, 0.85);
            self.airPressure += smoothedVelocity * pumpFactor;
            self.airPressure -= 0.45 * dt;

            if (self.airPressure < 0.0) {
                self.airPressure = 0.0;
            }
            if (self.airPressure > 1.0) {
                self.airPressure = 1.0;
            }

            self.lastLidAngle = angle;
        }
    }

    [self.harmoniumEngine processFadesWithDeltaTime:dt];
    [self.harmoniumEngine updateVolume:(float)self.airPressure];

    dispatch_async(dispatch_get_main_queue(), ^{
        self.airBar.doubleValue = self.airPressure * 100.0;
        self.angleField.stringValue = [NSString stringWithFormat:@"Bellows pressure %.0f%%", self.airPressure * 100.0];
    });

    self.lastUpdateTime = currentTime;
}

#pragma mark - Legend and Note Mapping

- (void)updateLegend {
    NSMutableArray<NSString *> *segments = [NSMutableArray array];
    for (NSInteger index = 0; index < self.mappedKeys.count; index++) {
        char key = [self.mappedKeys[index] charValue];
        int midi = [self getMidiNoteForKey:key];
        NSString *name = [self noteNameForMidi:midi];
        [segments addObject:[NSString stringWithFormat:@"%c  %@", toupper(key), name]];
    }

    NSString *currentScale = self.scalePopUp.selectedItem.title ?: @"Chromatic";
    self.legendField.stringValue = [NSString stringWithFormat:@"Current map • %@\n%@", currentScale, [segments componentsJoinedByString:@"   "]];
}

- (int)getMidiNoteForKey:(char)key {
    int base = kKeyToMidiNote[(int)key];
    if (base == 0) {
        return -1;
    }

    NSString *currentScale = self.scalePopUp.selectedItem.title;
    if ([currentScale isEqualToString:@"Chromatic"] || self.scaleNoteMapping[currentScale] == nil) {
        return base;
    }

    NSArray<NSNumber *> *intervals = self.scaleNoteMapping[currentScale];
    int root = 48;
    int best = base;
    int minDistance = INT_MAX;

    for (int octave = -1; octave <= 2; octave++) {
        for (NSNumber *interval in intervals) {
            int candidate = root + interval.intValue + octave * 12;
            int distance = abs(candidate - base);
            if (distance < minDistance) {
                minDistance = distance;
                best = candidate;
            }
        }
    }

    return best;
}

- (NSString *)noteNameForMidi:(int)midiNote {
    if (midiNote < 0) {
        return @"-";
    }

    if (self.currentNamingMode == NoteNamingModeSargam) {
        NSArray<NSString *> *sargam = @[@"Sa", @"re", @"Re", @"ga", @"Ga", @"Ma", @"MA", @"Pa", @"dha", @"Dha", @"ni", @"Ni"];
        int interval = (midiNote - 48) % 12;
        if (interval < 0) {
            interval += 12;
        }

        NSString *name = sargam[interval];
        int octave = midiNote / 12;
        if (octave < 4) {
            return [NSString stringWithFormat:@"%@̣", name];
        }
        if (octave > 4) {
            return [NSString stringWithFormat:@"%@̇", name];
        }
        return name;
    }

    NSArray<NSString *> *names = @[@"C", @"C#", @"D", @"D#", @"E", @"F", @"F#", @"G", @"G#", @"A", @"A#", @"B"];
    int octave = (midiNote / 12) - 1;
    NSString *name = names[midiNote % 12];
    return [NSString stringWithFormat:@"%@%d", name, octave];
}

#pragma mark - Cleanup

- (void)applicationWillTerminate:(NSNotification *)notification {
    [self.updateTimer invalidate];
    [self.harmoniumEngine stopEngine];
}

@end
