function GetRootPanel(): GenericPanel {
    let panel: GenericPanel = $.GetContextPanel();
    let temp = panel.GetParent();
    while (temp) {
        panel = temp;
        temp = panel.GetParent();
    }
    return panel;
}

$.Schedule(1.0, () => {
    let root = $.GetContextPanel();
    $.CreatePanel('Label', root, 'BallsDotCom', { text: 'BallsBallsBallsBallsBallsBalls' });
    $.Msg("FUUUUUUUUCK FUUUUUUUUUUUUUUUUUUUUUUUUCK FUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUFK")
});