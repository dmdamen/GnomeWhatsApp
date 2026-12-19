import Gio from 'gi://Gio';
import {describe, it, expect} from './harness.js';
import {APP_ID, BUS_NAME, IFACE_NAME, IFACE_XML, OBJECT_PATH} from '../lib/dbus.js';

describe('D-Bus contract', () => {
    it('uses the project app ID for every name', () => {
        expect(APP_ID).toBe('io.github.dmdamen.GnomeWhatsApp');
        expect(BUS_NAME).toBe(APP_ID);
        expect(OBJECT_PATH).toBe('/io/github/dmdamen/GnomeWhatsApp/Bridge');
        expect(IFACE_NAME).toBe('io.github.dmdamen.GnomeWhatsApp.Bridge');
    });
    it('describes the bridge interface', () => {
        const iface = Gio.DBusNodeInfo.new_for_xml(IFACE_XML).lookup_interface(IFACE_NAME);
        expect(iface.methods.map(m => m.name)).toEqual(['Toggle', 'Show', 'Quit', 'OpenChat', 'SendMessage']);
        expect(iface.properties.map(p => p.name)).toEqual(['State', 'UnreadCount', 'Chats', 'Visible']);
    });
});
