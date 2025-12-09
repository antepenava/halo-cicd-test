create table halodb.mpd_sp_link_mp_pp (
    mpd_mp_pp_id         number not null enable,
    mpd_sp_id            number not null enable,
    created_date         timestamp(6) default current_timestamp not null enable,
    nullified_date       timestamp(6),
    halo_code_pp         varchar2(60 char),
    halo_code_sp         varchar2(60 char),
    sender_local_code    varchar2(60 char),
    mpd_sp_link_mp_pp_id number default halo.seq_mpd_sp_link_mp_pp_pk.nextval not null enable,
    last_modified_date   timestamp(6) default current_timestamp,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    cache;

create unique index halodb.idx_mpd_sp_link_mp_pp_pk on
    halodb.mpd_sp_link_mp_pp (
        mpd_sp_link_mp_pp_id
    );

create unique index halodb.idx_mpd_sp_link_mp_pp_unq on
    halodb.mpd_sp_link_mp_pp (
        mpd_mp_pp_id,
        mpd_sp_id
    );

alter table halodb.mpd_sp_link_mp_pp
    add constraint pk_mpd_sp_link_mp_pp_id
        primary key ( mpd_sp_link_mp_pp_id )
            using index halodb.idx_mpd_sp_link_mp_pp_pk enable;

alter table halodb.mpd_sp_link_mp_pp
    add constraint unq_mpd_sp_link_mp_pp_id
        unique ( mpd_mp_pp_id,
                 mpd_sp_id )
            using index halodb.idx_mpd_sp_link_mp_pp_unq enable;


-- sqlcl_snapshot {"hash":"e481cfdf58a1002205e2f13ec5592647dc3f1069","type":"TABLE","name":"MPD_SP_LINK_MP_PP","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MPD_SP_LINK_MP_PP</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREATED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NULLIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PP</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_SP</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_LINK_MP_PP_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MPD_SP_LINK_MP_PP_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_MPD_SP_LINK_MP_PP_ID</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_SP_LINK_MP_PP_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <UNIQUE_KEY_CONSTRAINT_LIST>\n         <UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>UNQ_MPD_SP_LINK_MP_PP_ID</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_MP_PP_ID</NAME>\n               </COL_LIST_ITEM>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_SP_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n      </UNIQUE_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n      <TABLE_PROPERTIES>\n         <CACHE></CACHE>\n      </TABLE_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}