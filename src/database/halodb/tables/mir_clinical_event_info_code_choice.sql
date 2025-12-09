create table halodb.mir_clinical_event_info_code_choice (
    mir_clinical_event_info_code_choice_id number default halo.seq_mir_clinical_event_info_code_choice_pk.nextval not null enable,
    mir_clinical_event_info_id             number not null enable,
    imdrf_code_choice_value                varchar2(10 char),
    seq_significance                       number,
    last_modified_date                     timestamp(6) default current_timestamp not null enable,
    entity_id                              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_clinical_event_info_code_choice on
    halodb.mir_clinical_event_info_code_choice (
        mir_clinical_event_info_code_choice_id
    );

alter table halodb.mir_clinical_event_info_code_choice
    add constraint pk_mir_clinical_event_info_code_choice
        primary key ( mir_clinical_event_info_code_choice_id )
            using index halodb.pk_mir_clinical_event_info_code_choice enable;


-- sqlcl_snapshot {"hash":"b8b755b69b655f751793adf1df99bac464b49bb5","type":"TABLE","name":"MIR_CLINICAL_EVENT_INFO_CODE_CHOICE","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CLINICAL_EVENT_INFO_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>IMDRF_CODE_CHOICE_VALUE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>10</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_SIGNIFICANCE</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}