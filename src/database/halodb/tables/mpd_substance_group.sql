create table halodb.mpd_substance_group (
    substance_group_type_id  number,
    base_substance_halo_code varchar2(60 char),
    mpd_st_source_id         number,
    sender_local_code        varchar2(60 char),
    master_id                number not null disable,
    revision                 number not null disable,
    mpd_substance_group_id   number default halo.seq_mpd_substance_group_pk.nextval not null disable,
    comment_sub_grp          varchar2(2000 char),
    last_modified_date       timestamp(6) default current_timestamp not null disable,
    suppress_coding_flag     number(1, 0),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    halo_code                varchar2(43 byte) generated always as ( 'SGR' || trim(to_char(master_id)) ) virtual,
    mpd_pi_id                number,
    name_variation_type_id   number default 3
);

create unique index halodb.idx_mpd_sub_grp_pk on
    halodb.mpd_substance_group (
        mpd_substance_group_id
    );

alter table halodb.mpd_substance_group add constraint ak_mpd_sub_group_master_rev unique ( master_id,
                                                                                           revision ) disable;

alter table halodb.mpd_substance_group
    add constraint mpd_substance_group_pk
        primary key ( mpd_substance_group_id )
            using index halodb.idx_mpd_sub_grp_pk enable;


-- sqlcl_snapshot {"hash":"3c34e6a13c1225af50cab66d5312db641cae045f","type":"TABLE","name":"MPD_SUBSTANCE_GROUP","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MPD_SUBSTANCE_GROUP</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTANCE_GROUP_TYPE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>BASE_SUBSTANCE_HALO_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL>\n               <DISABLE></DISABLE>\n               <NOVALIDATE></NOVALIDATE>\n            </NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL>\n               <DISABLE></DISABLE>\n               <NOVALIDATE></NOVALIDATE>\n            </NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_GROUP_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MPD_SUBSTANCE_GROUP_PK.nextVal</DEFAULT>\n            <NOT_NULL>\n               <DISABLE></DISABLE>\n               <NOVALIDATE></NOVALIDATE>\n            </NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COMMENT_SUB_GRP</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>2000</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL>\n               <DISABLE></DISABLE>\n               <NOVALIDATE></NOVALIDATE>\n            </NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SUPPRESS_CODING_FLAG</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <PRECISION>1</PRECISION>\n            <SCALE>0</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL>\n               <DISABLE></DISABLE>\n               <NOVALIDATE></NOVALIDATE>\n            </NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>43</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <VIRTUAL>'SGR'||TRIM(TO_CHAR(\"MASTER_ID\"))</VIRTUAL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NAME_VARIATION_TYPE_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>3</DEFAULT>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_GROUP_PK</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_SUBSTANCE_GROUP_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <UNIQUE_KEY_CONSTRAINT_LIST>\n         <UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>AK_MPD_SUB_GROUP_MASTER_REV</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MASTER_ID</NAME>\n               </COL_LIST_ITEM>\n               <COL_LIST_ITEM>\n                  <NAME>REVISION</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <DISABLE></DISABLE>\n            <NOVALIDATE></NOVALIDATE>\n         </UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n      </UNIQUE_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}