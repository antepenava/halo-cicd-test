create table halodb.temp_icsr_case_prod_agg_rep_load (
    master_id                                   number,
    revision                                    number,
    incident_drug_dose_cumulative_d             varchar2(4000 byte),
    incident_drug_reported_name_other_suspect_d varchar2(4000 byte),
    incident_drug_coded_title_other_suspect_d   varchar2(4000 byte),
    incident_drug_coded_title_conmeds_d         varchar2(4000 byte),
    incident_drug_coded_title_interacting_d     varchar2(4000 byte),
    incident_drug_coded_title_notadmin_d        varchar2(4000 byte),
    entity_id                                   number
);

alter table halodb.temp_icsr_case_prod_agg_rep_load
    add constraint pk_temp_icsr_case_prod_agg_rep_load
        primary key ( master_id,
                      revision,
                      entity_id )
            using index enable;


-- sqlcl_snapshot {"hash":"bd12482835af6b64de43df17459132bcd7d5ed29","type":"TABLE","name":"TEMP_ICSR_CASE_PROD_AGG_REP_LOAD","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>TEMP_ICSR_CASE_PROD_AGG_REP_LOAD</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INCIDENT_DRUG_DOSE_CUMULATIVE_D</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INCIDENT_DRUG_REPORTED_NAME_OTHER_SUSPECT_D</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INCIDENT_DRUG_CODED_TITLE_OTHER_SUSPECT_D</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INCIDENT_DRUG_CODED_TITLE_CONMEDS_D</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INCIDENT_DRUG_CODED_TITLE_INTERACTING_D</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INCIDENT_DRUG_CODED_TITLE_NOTADMIN_D</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>4000</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_TEMP_ICSR_CASE_PROD_AGG_REP_LOAD</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MASTER_ID</NAME>\n               </COL_LIST_ITEM>\n               <COL_LIST_ITEM>\n                  <NAME>REVISION</NAME>\n               </COL_LIST_ITEM>\n               <COL_LIST_ITEM>\n                  <NAME>ENTITY_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}