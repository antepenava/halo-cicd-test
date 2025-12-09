create table halodb.gom_e2br3_g_k_10_r (
    id                 number default halo.gom_e2br3_g_k_10_r_seq.nextval,
    master_id          number,
    revision           number,
    g_k_10_r           number(2, 0),
    product_id         number,
    seq_num            number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_adr_drug_additional_pk on
    halodb.gom_e2br3_g_k_10_r (
        id
    );

alter table halodb.gom_e2br3_g_k_10_r
    add constraint adr_drug_additional_pk
        primary key ( id )
            using index halodb.idx_adr_drug_additional_pk enable;

alter table halodb.gom_e2br3_g_k_10_r
    add constraint cns_gom_e2br3_g_k_10_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_10_r
    add constraint cns_gom_e2br3_g_k_10_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_g_k_10_r
    add constraint gom_e2br3_g_k_10_r_id_nn check ( id is not null ) enable;


-- sqlcl_snapshot {"hash":"8df78fea40b8d63935ed7135c802f06f0f002d9f","type":"TABLE","name":"GOM_E2BR3_G_K_10_R","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_E2BR3_G_K_10_R</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.GOM_E2BR3_G_K_10_R_SEQ.nextVal</DEFAULT>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>G_K_10_R</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <PRECISION>2</PRECISION>\n            <SCALE>0</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <CHECK_CONSTRAINT_LIST>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>CNS_GOM_E2BR3_G_K_10_R_REVISION_NN</NAME>\n            <CONDITION>REVISION IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>GOM_E2BR3_G_K_10_R_ID_NN</NAME>\n            <CONDITION>ID IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>CNS_GOM_E2BR3_G_K_10_R_MASTER_ID_NN</NAME>\n            <CONDITION>MASTER_ID IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n      </CHECK_CONSTRAINT_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>ADR_DRUG_ADDITIONAL_PK</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}