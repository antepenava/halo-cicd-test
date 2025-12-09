create table halodb.mir_eudamed_ref_multi_dev (
    mir_eudamed_ref_multi_dev_id number default halo.seq_mir_eudamed_ref_multi_dev_pk.nextval not null enable,
    mir_admin_info_id            number not null enable,
    eudamed_ref_multi_dev_value  varchar2(50 char),
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_eudamed_ref_multi_dev on
    halodb.mir_eudamed_ref_multi_dev (
        mir_eudamed_ref_multi_dev_id
    );

alter table halodb.mir_eudamed_ref_multi_dev
    add constraint pk_mir_eudamed_ref_multi_dev
        primary key ( mir_eudamed_ref_multi_dev_id )
            using index halodb.pk_mir_eudamed_ref_multi_dev enable;


-- sqlcl_snapshot {"hash":"1e28b6e63973d90ab8220394f9e0f63b15833011","type":"TABLE","name":"MIR_EUDAMED_REF_MULTI_DEV","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MIR_EUDAMED_REF_MULTI_DEV</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_EUDAMED_REF_MULTI_DEV_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MIR_EUDAMED_REF_MULTI_DEV_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MIR_ADMIN_INFO_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>EUDAMED_REF_MULTI_DEV_VALUE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>50</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_MIR_EUDAMED_REF_MULTI_DEV</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MIR_EUDAMED_REF_MULTI_DEV_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}