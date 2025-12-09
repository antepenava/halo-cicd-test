create table halodb.mir_initial_reporter_info (
    mir_initial_reporter_info_id number default halo.seq_mir_initial_reporter_info_pk.nextval not null enable,
    mir_reporter_details_id      number,
    initial_reporter_role        varchar2(254 char),
    initial_reporter_role_other  varchar2(200 char),
    hc_fac_report_num            varchar2(200 char),
    master_id                    number not null enable,
    revision                     number not null enable,
    created_date                 timestamp(6) default current_timestamp not null enable,
    allow_contact_flag           number,
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_initial_reporter_info on
    halodb.mir_initial_reporter_info (
        mir_initial_reporter_info_id
    );

alter table halodb.mir_initial_reporter_info
    add constraint pk_mir_initial_reporter_info
        primary key ( mir_initial_reporter_info_id )
            using index halodb.pk_mir_initial_reporter_info enable;


-- sqlcl_snapshot {"hash":"3d9f7e1db8f249de2fcedd4e4c49f70b9a0282e2","type":"TABLE","name":"MIR_INITIAL_REPORTER_INFO","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MIR_INITIAL_REPORTER_INFO</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_INITIAL_REPORTER_INFO_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MIR_INITIAL_REPORTER_INFO_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MIR_REPORTER_DETAILS_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INITIAL_REPORTER_ROLE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>254</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>INITIAL_REPORTER_ROLE_OTHER</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>200</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HC_FAC_REPORT_NUM</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>200</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREATED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ALLOW_CONTACT_FLAG</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_MIR_INITIAL_REPORTER_INFO</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MIR_INITIAL_REPORTER_INFO_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}