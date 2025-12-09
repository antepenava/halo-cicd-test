create table halodb.mpd_sci_ing_grp_ing (
    mpd_sci_ing_grp_ing_id number default halo.seq_mpd_sci_ing_grp_ing_pk.nextval not null enable,
    mpd_substance_id       number,
    master_id              number not null enable,
    revision               number not null enable,
    mpd_sci_ing_grp_id     number not null enable,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_mpd_sci_ing_grp_ing_master_rev_ak on
    halodb.mpd_sci_ing_grp_ing (
        master_id,
        revision,
        mpd_substance_id
    );

create unique index halodb.pk_mpd_sci_ing_grp_ing on
    halodb.mpd_sci_ing_grp_ing (
        mpd_sci_ing_grp_ing_id
    );

alter table halodb.mpd_sci_ing_grp_ing
    add constraint ak_mpd_sci_ing_grp_ing_master_rev
        unique ( master_id,
                 revision,
                 mpd_substance_id )
            using index halodb.idx_mpd_sci_ing_grp_ing_master_rev_ak enable;

alter table halodb.mpd_sci_ing_grp_ing
    add constraint pk_mpd_sci_ing_grp_ing
        primary key ( mpd_sci_ing_grp_ing_id )
            using index halodb.pk_mpd_sci_ing_grp_ing enable;


-- sqlcl_snapshot {"hash":"14ad6e0042f4ac4189acbb5a90f93585467ba173","type":"TABLE","name":"MPD_SCI_ING_GRP_ING","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MPD_SCI_ING_GRP_ING</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SCI_ING_GRP_ING_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MPD_SCI_ING_GRP_ING_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SCI_ING_GRP_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_MPD_SCI_ING_GRP_ING</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_SCI_ING_GRP_ING_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <UNIQUE_KEY_CONSTRAINT_LIST>\n         <UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>AK_MPD_SCI_ING_GRP_ING_MASTER_REV</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MASTER_ID</NAME>\n               </COL_LIST_ITEM>\n               <COL_LIST_ITEM>\n                  <NAME>REVISION</NAME>\n               </COL_LIST_ITEM>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_SUBSTANCE_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n      </UNIQUE_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}