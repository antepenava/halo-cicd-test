-- liquibase formatted sql
-- changeset HALODB:1764329662909 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_lv_metadata.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_lv_metadata.sql:null:8d0ac61d331778a2dab6a7582354b4ce889a9253:create

create table halodb.gom_lv_metadata (
    refid              number,
    textcol1           varchar2(50 char),
    showcol1           number,
    textcol2           varchar2(50 char),
    showcol2           number,
    textcol3           varchar2(50 char),
    showcol3           number,
    textcol4           varchar2(50 char),
    showcol4           number,
    textcol5           varchar2(50 char),
    showcol5           number,
    textcol6           varchar2(50 char),
    showcol6           number,
    textcol7           varchar2(50 char),
    showcol7           number,
    textcol8           varchar2(50 char),
    showcol8           number,
    textcol9           varchar2(50 char),
    showcol9           number,
    textcol10          varchar2(50 char),
    showcol10          number,
    textcol11          varchar2(50 char),
    showcol11          number,
    textcol12          varchar2(50 char),
    showcol12          number,
    textcol13          varchar2(50 char),
    showcol13          number,
    limit_to_process   number,
    limit_to_group     number,
    textcol14          varchar2(50 char),
    showcol14          number,
    textcol15          varchar2(50 char),
    showcol15          number,
    lovcol1            varchar2(100 char),
    lovcol2            varchar2(100 char),
    lovcol3            varchar2(100 char),
    lovcol4            varchar2(100 char),
    lovcol5            varchar2(100 char),
    lovcol6            varchar2(100 char),
    lovcol7            varchar2(100 char),
    lovcol8            varchar2(100 char),
    lovcol9            varchar2(100 char),
    lovcol10           varchar2(100 char),
    lovcol11           varchar2(100 char),
    lovcol12           varchar2(100 char),
    lovcol13           varchar2(100 char),
    lovcol14           varchar2(100 char),
    lovcol15           varchar2(100 char),
    textcol16          varchar2(50 char),
    showcol16          number,
    lovcol16           varchar2(100 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    textcol17          varchar2(50 char),
    textcol18          varchar2(50 char),
    textcol19          varchar2(50 char),
    textcol20          varchar2(50 char),
    textcol21          varchar2(50 char),
    lovcol17           varchar2(100 char),
    lovcol18           varchar2(100 char),
    lovcol19           varchar2(100 char),
    lovcol20           varchar2(100 char),
    lovcol21           varchar2(100 char),
    showcol17          number,
    showcol18          number,
    showcol19          number,
    showcol20          number,
    showcol21          number,
    gom_lv_metadata_id number default ( halo.seq_gom_lv_metadata_pk.nextval ) not null enable
)
    parallel;

create unique index halodb.idx_gom_lv_metadata_pk on
    halodb.gom_lv_metadata (
        entity_id,
        refid
    );

alter table halodb.gom_lv_metadata
    add constraint gom_lv_metadata_pk
        primary key ( entity_id,
                      refid )
            using index halodb.idx_gom_lv_metadata_pk enable;

