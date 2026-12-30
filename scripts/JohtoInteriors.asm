JohtoPokecenter_Script:
	jp EnableAutoTextBoxDrawing

JohtoPokecenter_TextPointers:
	def_text_pointers
	dw_const JohtoPokecenterNurseText,  TEXT_JOHTOPOKECENTER_NURSE
	dw_const JohtoPokecenterFisherText, TEXT_JOHTOPOKECENTER_FISHER

JohtoPokecenterNurseText:
	script_pokecenter_nurse

JohtoPokecenterFisherText:
	text_far _JohtoPokecenterFisherText
	text_end


JohtoHouse1_Script:
	jp EnableAutoTextBoxDrawing

JohtoHouse1_TextPointers:
	def_text_pointers
	dw_const JohtoHouse1MomText, TEXT_JOHTOHOUSE1_MOM

JohtoHouse1MomText:
	text_far _JohtoHouse1MomText
	text_end


JohtoMart_Script:
	jp EnableAutoTextBoxDrawing

JohtoMart_TextPointers:
	def_text_pointers
	dw_const JohtoMartClerkText,     TEXT_JOHTOMART_CLERK
	dw_const JohtoMartYoungsterText, TEXT_JOHTOMART_YOUNGSTER

JohtoMartClerkText:
	script_mart POKE_BALL, POTION, ANTIDOTE, PARLYZ_HEAL, BURN_HEAL

JohtoMartYoungsterText:
	text_far _JohtoMartYoungsterText
	text_end


JohtoHouse2_Script:
	jp EnableAutoTextBoxDrawing

JohtoHouse2_TextPointers:
	def_text_pointers
	dw_const JohtoHouse2MomText,      TEXT_JOHTOHOUSE2_MOM
	dw_const JohtoHouse2MrPokemonText, TEXT_JOHTOHOUSE2_MRPOKEMON
	dw_const JohtoHouse2OakText,      TEXT_JOHTOHOUSE2_OAK

JohtoHouse2MomText:
	text_far _JohtoHouse2MomText
	text_end

JohtoHouse2MrPokemonText:
	text_far _JohtoHouse2MrPokemonText
	text_end

JohtoHouse2OakText:
	text_far _JohtoHouse2OakText
	text_end


JohtoSchool_Script:
	jp EnableAutoTextBoxDrawing

JohtoSchool_TextPointers:
	def_text_pointers
	dw_const JohtoSchoolEarlText,       TEXT_JOHTOSCHOOL_EARL
	dw_const JohtoSchoolYoungster1Text, TEXT_JOHTOSCHOOL_YOUNGSTER1
	dw_const JohtoSchoolGameboyKid1Text, TEXT_JOHTOSCHOOL_GAMEBOY_KID1
	dw_const JohtoSchoolGameboyKid2Text, TEXT_JOHTOSCHOOL_GAMEBOY_KID2
	dw_const JohtoSchoolYoungster2Text, TEXT_JOHTOSCHOOL_YOUNGSTER2
	dw_const JohtoSchoolNotebookText,   TEXT_JOHTOSCHOOL_NOTEBOOK

JohtoSchoolEarlText:
	text_far _JohtoSchoolEarlText
	text_end

JohtoSchoolYoungster1Text:
	text_far _JohtoSchoolYoungster1Text
	text_end

JohtoSchoolGameboyKid1Text:
	text_far _JohtoSchoolGameboyKid1Text
	text_end

JohtoSchoolGameboyKid2Text:
	text_far _JohtoSchoolGameboyKid2Text
	text_end

JohtoSchoolYoungster2Text:
	text_far _JohtoSchoolYoungster2Text
	text_end

JohtoSchoolNotebookText:
	text_far _JohtoSchoolNotebookText
	text_end


CherrygrovePokecenter_Script:
	jp EnableAutoTextBoxDrawing

CherrygrovePokecenter_TextPointers:
	def_text_pointers
	dw_const CherrygrovePokecenterNurseText, TEXT_CHERRYGROVEPOKECENTER_NURSE
	dw_const CherrygrovePokecenterGirlText,  TEXT_CHERRYGROVEPOKECENTER_GIRL

CherrygrovePokecenterNurseText:
	script_pokecenter_nurse

CherrygrovePokecenterGirlText:
	text_far _CherrygrovePokecenterGirlText
	text_end


CherrygroveMart_Script:
	jp EnableAutoTextBoxDrawing

CherrygroveMart_TextPointers:
	def_text_pointers
	dw_const CherrygroveMartClerkText, TEXT_CHERRYGROVEMART_CLERK
	dw_const CherrygroveMartBoyText,   TEXT_CHERRYGROVEMART_BOY

CherrygroveMartClerkText:
	script_mart POKE_BALL, POTION, ANTIDOTE, PARLYZ_HEAL, BURN_HEAL

CherrygroveMartBoyText:
	text_far _CherrygroveMartBoyText
	text_end


AzaleaPokecenter_Script:
	jp EnableAutoTextBoxDrawing

AzaleaPokecenter_TextPointers:
	def_text_pointers
	dw_const AzaleaPokecenterNurseText, TEXT_AZALEAPOKECENTER_NURSE
	dw_const AzaleaPokecenterGirlText,  TEXT_AZALEAPOKECENTER_GIRL

AzaleaPokecenterNurseText:
	script_pokecenter_nurse

AzaleaPokecenterGirlText:
	text_far _AzaleaPokecenterGirlText
	text_end


AzaleaMart_Script:
	jp EnableAutoTextBoxDrawing

AzaleaMart_TextPointers:
	def_text_pointers
	dw_const AzaleaMartClerkText,  TEXT_AZALEAMART_CLERK
	dw_const AzaleaMartGrampsText, TEXT_AZALEAMART_GRAMPS

AzaleaMartClerkText:
	script_mart POKE_BALL, POTION, SUPER_POTION, ANTIDOTE, PARLYZ_HEAL, ESCAPE_ROPE

AzaleaMartGrampsText:
	text_far _AzaleaMartGrampsText
	text_end


GoldenrodPokecenter_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodPokecenter_TextPointers:
	def_text_pointers
	dw_const GoldenrodPokecenterNurseText,        TEXT_GOLDENRODPOKECENTER_NURSE
	dw_const GoldenrodPokecenterCooltrainerFText, TEXT_GOLDENRODPOKECENTER_COOLTRAINER_F

GoldenrodPokecenterNurseText:
	script_pokecenter_nurse

GoldenrodPokecenterCooltrainerFText:
	text_far _GoldenrodPokecenterCooltrainerFText
	text_end


GoldenrodMart_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodMart_TextPointers:
	def_text_pointers
	dw_const GoldenrodMartClerkText,      TEXT_GOLDENRODMART_CLERK
	dw_const GoldenrodMartSuperNerdText,  TEXT_GOLDENRODMART_SUPER_NERD

GoldenrodMartClerkText:
	script_mart POKE_BALL, SUPER_POTION, ANTIDOTE, PARLYZ_HEAL, BURN_HEAL, SUPER_REPEL, ESCAPE_ROPE

GoldenrodMartSuperNerdText:
	text_far _GoldenrodMartSuperNerdText
	text_end
