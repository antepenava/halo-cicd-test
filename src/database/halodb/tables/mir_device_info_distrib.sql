create table halodb.mir_device_info_distrib (
    mir_device_info_distrib_id number default halo.seq_mir_device_info_distrib_pk.nextval not null enable,
    mir_device_info_id         number,
    distrib_outside_eu         varchar2(2000 char),
    distrib_all_countries_flag number,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_device_info_distrib on
    halodb.mir_device_info_distrib (
        mir_device_info_distrib_id
    );

alter table halodb.mir_device_info_distrib
    add constraint pk_mir_device_info_distrib
        primary key ( mir_device_info_distrib_id )
            using index halodb.pk_mir_device_info_distrib enable;


-- sqlcl_snapshot {"hash":"db993bcdf413d2ad1c63486aeb3eebb10a36f54c","type":"TABLE","name":"MIR_DEVICE_INFO_DISTRIB","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MIR_DEVICE_INFO_DISTRIB</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_DEVICE_INFO_DISTRIB_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MIR_DEVICE_INFO_DISTRIB_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MIR_DEVICE_INFO_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DISTRIB_OUTSIDE_EU</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>2000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DISTRIB_ALL_COUNTRIES_FLAG</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_MIR_DEVICE_INFO_DISTRIB</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MIR_DEVICE_INFO_DISTRIB_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}