#include <amxmodx>
#include <reapi>

#define PLUGIN     "resetscore(ReAPI)"
#define VERSION "1.0"
#define AUTHOR  "Phantom"

public plugin_init() {
	register_plugin(PLUGIN, VERSION, AUTHOR);

	RegisterHookChain(RG_CBasePlayer_Killed, "@PlayerKilled_Post", true);
	
	new const cmds[][] = { "say /rs", "say_team /rs", "/rs", "rs" };
	for(new i = 0; i < sizeof(cmds); i++) {
		register_clcmd(cmds[i], "@ResetScore");
	}
}

public @PlayerKilled_Post(const this, pevAttacker, iGib) {
	if(get_entvar(this, var_frags) <= 0) {
		set_entvar(this, var_frags, 0.0);
		set_member(this, m_iDeaths, 0);

		set_task(1.0, "@TaskDHUD", this);
	}
	return HC_CONTINUE;
}

@TaskDHUD(id) {
	set_dhudmessage(.red = 200, .green = 100,.blue = 0, 
	.x = -1.0, .y = 0.35, 
	.effects = 2, .fxtime = 0.1, .holdtime = 10.0, 
	.fadeintime = 0.1, .fadeouttime = 10.0);
	show_dhudmessage(id, "Ваш счёт автоматически обнулен");
}

public @ResetScore(iPlayer) {
	if(!is_user_connected(iPlayer)) return PLUGIN_HANDLED;

	set_entvar(iPlayer, var_frags, 0.0);
	set_member(iPlayer, m_iDeaths, 0);

	message_begin(MSG_ONE_UNRELIABLE, 76, .player = iPlayer);
	write_byte(iPlayer);
	write_string("^1Ваш счёт успешно обнулен");
	client_cmd(iPlayer, "spk buttons/blip1.wav");
	message_end();

	message_begin(MSG_ALL, 85);
	write_byte(iPlayer);
	write_short(0); write_short(0); write_short(0); write_short(0);
	message_end();
	
	return PLUGIN_HANDLED;
}