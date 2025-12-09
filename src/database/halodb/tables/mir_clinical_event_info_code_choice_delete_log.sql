create table halodb.mir_clinical_event_info_code_choice_delete_log (
    deleted_rowid                          varchar2(20 char),
    deleted_by                             varchar2(60 char),
    session_id                             varchar2(20 char),
    deleted_timestamp                      timestamp(6),
    entity_id                              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mir_clinical_event_info_code_choice_id number not null enable,
    pk                                     number default ( halo.seq_mir_clinical_event_info_code_choice_delete_log_pk.nextval ) not null
    enable
)
    parallel;

alter table halodb.mir_clinical_event_info_code_choice_delete_log
    add constraint mir_clinical_event_info_code_choice_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;


-- sqlcl_snapshot {"hash":"fb6b24f96c03dda10d521381fab3335fa441b853","type":"TABLE","name":"MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>20</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PK</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>(HALO.SEQ_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG_PK.nextVal)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <CHECK_CONSTRAINT_LIST>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG_DELETED_ROWID_NN</NAME>\n            <CONDITION>DELETED_ROWID IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n      </CHECK_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n      <TABLE_PROPERTIES>\n         <PARALLEL>AUTOMATIC</PARALLEL>\n      </TABLE_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}