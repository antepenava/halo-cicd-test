create table halodb.gom_dev_mfr_inv_code_choice (
    gom_dev_mfr_inv_code_choice_id number default halo.seq_gom_dev_mfr_inv_code_choice_pk.nextval not null enable,
    gom_dev_mfr_inv_id             number not null enable,
    code_choice_value              varchar2(8 char),
    code_choice_type_id            number not null enable,
    seq_significance               number,
    last_modified_date             timestamp(6) default current_timestamp not null enable,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_gom_dev_mfr_inv_code_choice_pk on
    halodb.gom_dev_mfr_inv_code_choice (
        gom_dev_mfr_inv_code_choice_id
    );

alter table halodb.gom_dev_mfr_inv_code_choice
    add constraint pk_gom_dev_mfr_inv_code_choice
        primary key ( gom_dev_mfr_inv_code_choice_id )
            using index halodb.idx_gom_dev_mfr_inv_code_choice_pk enable;


-- sqlcl_snapshot {"hash":"11dacf6495012d942e4cebab68a34425d75bbdfc","type":"TABLE","name":"GOM_DEV_MFR_INV_CODE_CHOICE","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_DEV_MFR_INV_CODE_CHOICE</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DEV_MFR_INV_CODE_CHOICE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_GOM_DEV_MFR_INV_CODE_CHOICE_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DEV_MFR_INV_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CODE_CHOICE_VALUE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>8</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CODE_CHOICE_TYPE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_SIGNIFICANCE</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>current_timestamp</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx', 'HALO_ENTITY_ID'), 0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_GOM_DEV_MFR_INV_CODE_CHOICE</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>GOM_DEV_MFR_INV_CODE_CHOICE_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}