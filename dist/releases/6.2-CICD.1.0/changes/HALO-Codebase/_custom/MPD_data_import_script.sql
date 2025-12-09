-- liquibase formatted sql
-- changeset  SqlCl:1764234316158 stripComments:false logicalFilePath:HALO-Codebase\_custom\MPD_data_import_script.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\MPD_data_import_script.sql:null:null:custom

alter session set current_schema = halo;

SET DEFINE OFF;

exec halo.halo_ctx.set_halo_entity_id(2);

declare
    v_seq_gap       PLS_INTEGER;
    v_seq_nextval   PLS_INTEGER;
	v_count			PLS_INTEGER;
    v_MPD_MP_GROUP_HALO_CODE    VARCHAR2(50);
    v_MPD_MP1_HALO_CODE         VARCHAR2(50);
    v_MPD_MP2_HALO_CODE         VARCHAR2(50);
    v_MPD_LIC1_HALO_CODE        VARCHAR2(50);
    v_MPD_LIC2_HALO_CODE        VARCHAR2(50);
    
	cursor cur_ADMIN_ROUTE is
	 select TO_CLOB(q'[{"HALO_message":{"MPD_entities":{"ADMIN_ROUTE":[{"HALO_CODE":null,"OPERATION_TYPE":"1","TERM_TYPE_CODE":"STD","ADMIN_ROUTE_NAME":"Occlusive","COMMENT_PHARM_FORM":"Occlusive dressing technique","DEPRECATED_FLAG":"N","SENDER_LOCAL_CODE":46,"HALO_CODE_SOURCE":"SRC710"}]}}}]') str from dual
	 union all
	 select TO_CLOB(q'[{"HALO_message":{"MPD_entities":{"ADMIN_ROUTE":[{"HALO_CODE":null,"OPERATION_TYPE":"1","TERM_TYPE_CODE":"STD","ADMIN_ROUTE_NAME":"Perilesional use","COMMENT_PHARM_FORM":"Perilesional use","DEPRECATED_FLAG":"N","SENDER_LOCAL_CODE":100001,"HALO_CODE_SOURCE":"SRC710"}]}}}]') str from dual
	;
    
	/*cursor cur_SOURCE is
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"SOURCE": [
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "COMFREY ROOT",
					"COMMENT_SOURCE": "COMFREY ROOT",
					"DEPRECATED_FLAG": "Y",
					"SENDER_LOCAL_CODE": "1000020013",
					"HALO_CODE_SOURCE": "SRC2"
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"SOURCE": [
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "European Food Safety Authority",
					"COMMENT_SOURCE": "European Food Safety Authority",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": "EFSA",
					"HALO_CODE_SOURCE": "SRC2"
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"SOURCE": [
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "European Medicines Agency",
					"COMMENT_SOURCE": "European Medicines Agency",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": "EMA",
					"HALO_CODE_SOURCE": "SRC2"
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"SOURCE": [
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "FDA",
					"COMMENT_SOURCE": "FDA",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": "FDA",
					"HALO_CODE_SOURCE": "SRC2"
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"SOURCE": [
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "INTERNATIONAL NOMENCLATURE OF COSMETIC INGREDIENTS",
					"COMMENT_SOURCE": "INTERNATIONAL NOMENCLATURE OF COSMETIC INGREDIENTS",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": "INCI",
					"HALO_CODE_SOURCE": "SRC2"
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"SOURCE": [
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "WHO DRUG INFORMATION",
					"COMMENT_SOURCE": "WHO DRUG INFORMATION",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": "WHO",
					"HALO_CODE_SOURCE": "SRC2"
				},
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "WORLD HEALTH ORGANISATION",
					"COMMENT_SOURCE": "WORLD HEALTH ORGANISATION",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": "WHO",
					"HALO_CODE_SOURCE": "SRC2"
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"SOURCE": [
				{
					"OPERATION_TYPE": "1",
					"TERM_TYPE_CODE": "STD",
					"SOURCE_NAME": "WORLD INTELLECTUAL PROPERTY ORGANIZATION",
					"COMMENT_SOURCE": "WORLD INTELLECTUAL PROPERTY ORGANIZATION",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": "WIPO",
					"HALO_CODE_SOURCE": "SRC2"
				}
			]
		}
	}
}]') str from dual
	;*/
    
	/*cursor cur_ATC is
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"ATC": [
				{
					"OPERATION_TYPE": "1",
					"HALO_CODE_SOURCE": "SRC2",
					"ATC_CODE": "N02",
					"ATC_LEVEL": 2,
					"ATC_DESC": "ANALGESICS",
					"TERM_TYPE_CODE": "STD",
					"COMMENT": "MHRA ATC Year 2023",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": 81357111
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"ATC": [
				{
					"OPERATION_TYPE": "1",
					"HALO_CODE_SOURCE": "SRC2",
					"ATC_CODE": "N02BE",
					"ATC_LEVEL": 4,
					"ATC_DESC": "Anilides",
					"TERM_TYPE_CODE": "STD",
					"COMMENT": "MHRA ATC Year 2023",
					"DEPRECATED_FLAG": "N",
					"SENDER_LOCAL_CODE": 81366601
				}
			]
		}
	}
}]') str from dual
	;*/
    
	cursor cur_SUBSTANCE is
	 select TO_CLOB(q'[{"HALO_message":{"MPD_entities":{"SUBSTANCE":[{"HALO_CODE":null,"OPERATION_TYPE":"1","COMMENT_SUBSTANCE":"INSULIN","SUBSTANCE_PREFERRED_NAME":"INSULIN","DEPRECATED_FLAG":"N","SENDER_LOCAL_CODE":3941,"HALO_CODE_SOURCE":"SRC710","TERM_TYPE_CODE":"STD"}]}}}]') str from dual
	 union all
	 select TO_CLOB(q'[{"HALO_message":{"MPD_entities":{"SUBSTANCE":[{"HALO_CODE":null,"OPERATION_TYPE":"1","COMMENT_SUBSTANCE":"ACETYLSALICYLIC ACID","SUBSTANCE_PREFERRED_NAME":"ACETYLSALICYLIC ACID","DEPRECATED_FLAG":"N","SENDER_LOCAL_CODE":6995,"HALO_CODE_SOURCE":"SRC710","TERM_TYPE_CODE":"STD"}]}}}]') str from dual
	;
    
	cursor cur_LICENSE is
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"LICENSE": [
				{
					"OPERATION_TYPE": 1,
					"AUTH_TYPE": "AUTH",
					"HALO_CODE_SOURCE": "SRC710",
					"HALO_CODE": null,
					"AUTH_COUNTRY_CODE": "GB",
					"AUTH_NUM": "PL 08977/0024",
					"AUTH_PROCEDURE_CODE": "NP",
					"AUTH_PROCEDURE": "EU Authorisation Procedure Class - National Procedure",
					"AUTH_STATUS_CODE": "V",
					"MAH_ORG_CODE": null,
					"SENDER_LOCAL_CODE": 11938922
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"LICENSE": [
				{
					"OPERATION_TYPE": 1,
					"AUTH_TYPE": "AUTH",
					"HALO_CODE_SOURCE": "SRC710",
					"HALO_CODE": null,
					"AUTH_COUNTRY_CODE": "GB",
					"AUTH_NUM": "PL 08977/0025",
					"AUTH_PROCEDURE_CODE": "NP",
					"AUTH_PROCEDURE": "EU Authorisation Procedure Class - National Procedure",
					"AUTH_STATUS_CODE": "V",
					"MAH_ORG_CODE": null,
					"SENDER_LOCAL_CODE": 11938923
				}
			]
		}
	}
}]') str from dual
	;
begin
    DELETE FROM MPD_ST_SOURCE;
    
    Insert into MPD_ST_SOURCE (MPD_ST_SOURCE_ID,SOURCE_NAME,HALO_CODE,OWNER_ORG_ID,COMMENT_SOURCE,CREATED_DATE,CREATED_BY,REPLACED_DATE,NULLIFIED_DATE,DEPRECATED_FLAG,SENDER_LOCAL_CODE,NULLIFIED_BY,REPLACED_BY,COUNTRY_ISO2_CODE,LAST_MODIFIED_DATE) values (0,'HALO Default','SRC0',1,'HALO Default Source, so that all records have a source.',to_timestamp('06-DEC-23 10.25.38.869697000 AM','DD-MON-RR HH.MI.SSXFF AM'),null,null,null,null,'HALO',null,null,null,to_timestamp('06-DEC-23 10.25.38.869767000 AM','DD-MON-RR HH.MI.SSXFF AM'));
	Insert into MPD_ST_SOURCE (MPD_ST_SOURCE_ID,SOURCE_NAME,HALO_CODE,OWNER_ORG_ID,COMMENT_SOURCE,CREATED_DATE,CREATED_BY,REPLACED_DATE,NULLIFIED_DATE,DEPRECATED_FLAG,SENDER_LOCAL_CODE,NULLIFIED_BY,REPLACED_BY,COUNTRY_ISO2_CODE,LAST_MODIFIED_DATE) values (710,'ARGUS','SRC710',6404295,null,to_timestamp('07-DEC-22 08.06.01.216523000 AM','DD-MON-RR HH.MI.SSXFF AM'),'CURRENT_USER TO DO',null,null,0,'125255',null,null,null,to_timestamp('23-MAY-23 12.45.23.200298000 PM','DD-MON-RR HH.MI.SSXFF AM'));

	/*FOR cur in cur_SOURCE
	LOOP
		HALO.MPD_IMPORT_JSON.IMPORT_SOURCE (p_JSON_Text => cur.str, p_Msg_PK => null);
	END LOOP;*/
	
	HALO.MPD_IMPORT_JSON.IMPORT_MP_GRP (p_JSON_Text => TO_CLOB(q'[{"HALO_message":{"MPD_entities":{"MP_GROUPS":[{"HALO_CODE":null,"OPERATION_TYPE":"1","PRODUCT_TYPE_CODE":"MEDICINE","NAME_VARIATION_TYPE_CODE":"GRP_PGR","GROUP_NAME":"HALO Product Family Test","SENDER_LOCAL_CODE":100024,"HALO_CODE_SOURCE":"SRC710"}]}}}]'), p_Msg_PK => null);
        
    SELECT HALO_CODE
    INTO v_MPD_MP_GROUP_HALO_CODE
    FROM MPD_MP_GROUP
    WHERE MASTER_ID = (SELECT MAX(MASTER_ID) FROM MPD_MP_GROUP);
	
	FOR cur in cur_ADMIN_ROUTE
	LOOP
		HALO.MPD_IMPORT_JSON.IMPORT_ADMIN_ROUTE (p_JSON_Text => cur.str, p_Msg_PK => null);
	END LOOP;
	
	/*FOR cur in cur_ATC
	LOOP
		HALO.MPD_IMPORT_JSON.IMPORT_ATC (p_JSON_Text => cur.str, p_Msg_PK => null);
	END LOOP;*/
	
	v_count := 0;
	FOR cur in cur_SUBSTANCE
	LOOP
		HALO.MPD_IMPORT_JSON.IMPORT_SUBSTANCE (p_JSON_Text => cur.str, p_Msg_PK => null);
		v_count := v_count + 1;
		IF v_count = 1
		THEN
			UPDATE MPD_SUBSTANCE
			SET HALO_CODE = 'SUB0000001'
			WHERE MPD_SUBSTANCE_ID = (SELECT MAX(MPD_SUBSTANCE_ID) FROM MPD_SUBSTANCE);
		ELSIF v_count = 2
		THEN
			UPDATE MPD_SUBSTANCE
			SET HALO_CODE = 'SUB0000002'
			WHERE MPD_SUBSTANCE_ID = (SELECT MAX(MPD_SUBSTANCE_ID) FROM MPD_SUBSTANCE);
		END IF;
	END LOOP;
	v_count := 0;
	
	FOR cur in ( select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"MPS": [
				{
					"HALO_CODE": null,
					"OPERATION_TYPE": "1",
					"HALO_CODE_MP_GROUP": "]'||v_MPD_MP_GROUP_HALO_CODE||q'[",
					"HALO_CODE_SOURCE": "SRC710",
					"PRODUCT_TYPE_CODE": "MEDICINE",
					"AUTH_TYPE_CODE": "AUTH",
					"SENDER_LOCAL_CODE": 100032,
					"PRODUCT_CODE": null,
					"FULL_NAME": "Panodil",
					"STRENGTH_PART": "500",
					"PHARM_FORM_PART": null,
					"FORMULATION_PART": null,
					"TRADEMARK_NAME_PART": null,
					"PRODUCT_OTHER_NAME": null,
					"PRODUCT_SHORT_NAME": "Pan",
					"PRODUCT_GENERIC_NAME": "PARACETAMOL",
					"COMMENT_PRODUCT": null,
					"EFFECTIVE_DATE": null,
					"PRODUCT_COMPANY_NAME": null,
					"COUNTRY_ISO2_CODE": null,
					"OWNER_ORG_CODE": null,
					"MP_INDS": [
						{
							"MEDDRA_VERSION": "25",
							"MEDDRA_LEVEL": "4",
							"MEDDRA_CODE": null,
							"SENDER_LOCAL_CODE": null,
							"HALO_CODE_SOURCE": "SRC710"
						}
					],
					"MP_LICENSES": [],
					"MP_PPS": [
						{
							"HALO_CODE": null,
							"HALO_CODE_PHARM_FORM": null,
							"UNIT_OF_PRESENTATION": null,
							"SENDER_LOCAL_CODE": 100032,
							"HALO_CODE_SOURCE": "SRC710",
							"INGREDIENTS": [
								{
									"HALO_CODE_SUBSTANCE": "SUB0000001",
									"INGREDIENT_ROLE": "ACT",
									"LOW_AMOUNT_NUMER_VALUE": null,
									"LOW_AMOUNT_NUMER_PREFIX_CODE": null,
									"LOW_AMOUNT_NUMER_UNIT": null,
									"LOW_AMOUNT_DENOM_VALUE": null,
									"LOW_AMOUNT_DENOM_PREFIX_CODE": null,
									"LOW_AMOUNT_DENOM_UNIT": null,
									"HIGH_AMOUNT_NUMER_VALUE": null,
									"HIGH_AMOUNT_NUMER_PREFIX_CODE": null,
									"HIGH_AMOUNT_NUMER_UNIT": null,
									"HIGH_AMOUNT_DENOM_VALUE": null,
									"HIGH_AMOUNT_DENOM_PREFIX_CODE": null,
									"HIGH_AMOUNT_DENOM_UNIT": null,
									"SENDER_LOCAL_CODE": 6363
								}
							]
						}
					]
				}
			]
		}
	}
}]')  str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"MPS": [
				{
					"HALO_CODE": null,
					"OPERATION_TYPE": "1",
					"HALO_CODE_MP_GROUP": "]'||v_MPD_MP_GROUP_HALO_CODE||q'[",
					"HALO_CODE_SOURCE": "SRC710",
					"PRODUCT_TYPE_CODE": "MEDICINE",
					"AUTH_TYPE_CODE": "AUTH",
					"SENDER_LOCAL_CODE": 100033,
					"PRODUCT_CODE": null,
					"FULL_NAME": "SEMAGLUTIDE",
					"STRENGTH_PART": "125",
					"PHARM_FORM_PART": null,
					"FORMULATION_PART": null,
					"TRADEMARK_NAME_PART": null,
					"PRODUCT_OTHER_NAME": null,
					"PRODUCT_SHORT_NAME": "OZEMP",
					"PRODUCT_GENERIC_NAME": "OZEMPIC",
					"COMMENT_PRODUCT": null,
					"EFFECTIVE_DATE": null,
					"PRODUCT_COMPANY_NAME": null,
					"COUNTRY_ISO2_CODE": null,
					"OWNER_ORG_CODE": null,
					"MP_INDS": [
						{
							"MEDDRA_VERSION": "25",
							"MEDDRA_LEVEL": "4",
							"MEDDRA_CODE": "10012594",
							"SENDER_LOCAL_CODE": "Diabetes",
							"HALO_CODE_SOURCE": "SRC710"
						}
					],
					"MP_LICENSES": [],
					"MP_PPS": [
						{
							"HALO_CODE": null,
							"HALO_CODE_PHARM_FORM": null,
							"UNIT_OF_PRESENTATION": null,
							"SENDER_LOCAL_CODE": 100033,
							"HALO_CODE_SOURCE": "SRC710",
							"INGREDIENTS": [
								{
									"HALO_CODE_SUBSTANCE": "SUB0000002",
									"INGREDIENT_ROLE": "ACT",
									"LOW_AMOUNT_NUMER_VALUE": null,
									"LOW_AMOUNT_NUMER_PREFIX_CODE": null,
									"LOW_AMOUNT_NUMER_UNIT": null,
									"LOW_AMOUNT_DENOM_VALUE": null,
									"LOW_AMOUNT_DENOM_PREFIX_CODE": null,
									"LOW_AMOUNT_DENOM_UNIT": null,
									"HIGH_AMOUNT_NUMER_VALUE": null,
									"HIGH_AMOUNT_NUMER_PREFIX_CODE": null,
									"HIGH_AMOUNT_NUMER_UNIT": null,
									"HIGH_AMOUNT_DENOM_VALUE": null,
									"HIGH_AMOUNT_DENOM_PREFIX_CODE": null,
									"HIGH_AMOUNT_DENOM_UNIT": null,
									"SENDER_LOCAL_CODE": 105772
								}
							]
						}
					]
				}
			]
		}
	}
}]') str from dual)
	LOOP
		HALO.MPD_IMPORT_JSON.IMPORT_MP (p_JSON_Text => cur.str, p_Msg_PK => null);
		v_count := v_count + 1;
		IF v_count = 1
		THEN
			SELECT HALO_CODE
            INTO v_MPD_MP1_HALO_CODE
            FROM MPD_MP
            WHERE MASTER_ID = (SELECT MAX(MASTER_ID) FROM MPD_MP);
		ELSIF v_count = 2
		THEN
			SELECT HALO_CODE
            INTO v_MPD_MP2_HALO_CODE
            FROM MPD_MP
            WHERE MASTER_ID = (SELECT MAX(MASTER_ID) FROM MPD_MP);
		END IF;
	END LOOP;
	v_count := 0;
	
	FOR cur in (select TO_CLOB(q'[{
  "HALO_message" :
  {
    "MPD_entities" :
    {
      "LINK_GRP_MP" :
      [
        {
          "OPERATION_TYPE" : 8,
          "HALO_CODE_MP" : "]'||v_MPD_MP1_HALO_CODE||q'[",
          "HALO_CODE_GROUP" : "]'||v_MPD_MP_GROUP_HALO_CODE||q'[",
          "HALO_CODE_SOURCE" : "SRC710"
        }
      ]
    }
  }
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
  "HALO_message" :
  {
    "MPD_entities" :
    {
      "LINK_GRP_MP" :
      [
        {
          "OPERATION_TYPE" : 8,
          "HALO_CODE_MP" : "]'||v_MPD_MP2_HALO_CODE||q'[",
          "HALO_CODE_GROUP" : "]'||v_MPD_MP_GROUP_HALO_CODE||q'[",
          "HALO_CODE_SOURCE" : "SRC710"
        }
      ]
    }
  }
}]') from dual)
	LOOP
		HALO.MPD_IMPORT_JSON.LINK_GRP_MP (p_JSON_Text => cur.str, p_Msg_PK => null);
	END LOOP;
	
	FOR cur in cur_LICENSE
	LOOP
		HALO.MPD_IMPORT_JSON.IMPORT_LICENSE (p_JSON_Text => cur.str, p_Msg_PK => null);
		v_count := v_count + 1;
		IF v_count = 1
		THEN
			SELECT HALO_CODE
            INTO v_MPD_LIC1_HALO_CODE
            FROM MPD_MP_LICENSE
            WHERE MASTER_ID = (SELECT MAX(MASTER_ID) FROM MPD_MP_LICENSE);
		ELSIF v_count = 2
		THEN
			SELECT HALO_CODE
            INTO v_MPD_LIC2_HALO_CODE
            FROM MPD_MP_LICENSE
            WHERE MASTER_ID = (SELECT MAX(MASTER_ID) FROM MPD_MP_LICENSE);
		END IF;
	END LOOP;
	v_count := 0;
	
	FOR cur in (select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"LINK_MP_LICENSE": [
				{
					"OPERATION_TYPE": 8,
					"HALO_CODE_MP": "]'||v_MPD_MP1_HALO_CODE||q'[",
					"HALO_CODE_LICENSE": "]'||v_MPD_LIC1_HALO_CODE||q'[",
					"HALO_CODE_SOURCE": "SRC710"
				}
			]
		}
	}
}]') str from dual
	 union all
	 select TO_CLOB(q'[{
	"HALO_message": {
		"MPD_entities": {
			"LINK_MP_LICENSE": [
				{
					"OPERATION_TYPE": 8,
					"HALO_CODE_MP": "]'||v_MPD_MP2_HALO_CODE||q'[",
					"HALO_CODE_LICENSE": "]'||v_MPD_LIC2_HALO_CODE||q'[",
					"HALO_CODE_SOURCE": "SRC710"
				}
			]
		}
	}
}]') str from dual)
	LOOP
		HALO.MPD_IMPORT_JSON.LINK_MP_LICENSE (p_JSON_Text => cur.str, p_Msg_PK => null);
	END LOOP;
	
	update gom_process_master 
	set MASTER_ORGENTITY_ID = 8 
	where MASTER_COREPROCESS = 14
	and MASTER_ORGENTITY_ID NOT IN (select ORGENTITIES_ID from gom_orgentities);

	
end;

