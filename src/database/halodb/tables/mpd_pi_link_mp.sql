create table halodb.mpd_pi_link_mp (
    mpd_pi_id          number not null enable,
    mpd_mp_id          number not null enable,
    created_date       timestamp(6) default current_timestamp,
    nullified_date     timestamp(6),
    halo_code_pi       varchar2(60 char),
    halo_code_mp       varchar2(60 char),
    mpd_pi_link_mp_id  number default halo.seq_mpd_pi_link_mp_pk.nextval not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory
    cache
        parallel;

create unique index halodb.mpd_pi_link_mp_pk on
    halodb.mpd_pi_link_mp (
        mpd_pi_link_mp_id
    );

create unique index halodb.mpd_pi_link_mp_unq on
    halodb.mpd_pi_link_mp (
        mpd_pi_id,
        mpd_mp_id
    );

alter table halodb.mpd_pi_link_mp
    add constraint pk_mpd_pi_link_mp
        primary key ( mpd_pi_link_mp_id )
            using index halodb.mpd_pi_link_mp_pk enable;

alter table halodb.mpd_pi_link_mp
    add constraint unq_mpd_pi_link_mp
        unique ( mpd_pi_id,
                 mpd_mp_id )
            using index halodb.mpd_pi_link_mp_unq enable;


-- sqlcl_snapshot {"hash":"138aa6ba2c8a3e6f09d0b926c61a2707e3d27aa3","type":"TABLE","name":"MPD_PI_LINK_MP","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MPD_PI_LINK_MP</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREATED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NULLIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PI</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_MP</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>60</LENGTH>\n            <CHAR_SEMANTICS></CHAR_SEMANTICS>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_LINK_MP_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.SEQ_MPD_PI_LINK_MP_PK.nextVal</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>PK_MPD_PI_LINK_MP</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_PI_LINK_MP_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <UNIQUE_KEY_CONSTRAINT_LIST>\n         <UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>UNQ_MPD_PI_LINK_MP</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_PI_ID</NAME>\n               </COL_LIST_ITEM>\n               <COL_LIST_ITEM>\n                  <NAME>MPD_MP_ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </UNIQUE_KEY_CONSTRAINT_LIST_ITEM>\n      </UNIQUE_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n         <INMEMORY>\n            <STATE>DISABLE</STATE>\n         </INMEMORY>\n      </PHYSICAL_PROPERTIES>\n      <TABLE_PROPERTIES>\n         <CACHE></CACHE>\n         <PARALLEL>AUTOMATIC</PARALLEL>\n      </TABLE_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}