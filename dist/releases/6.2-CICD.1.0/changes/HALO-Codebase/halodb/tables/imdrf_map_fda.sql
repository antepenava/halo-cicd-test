-- liquibase formatted sql
-- changeset HALODB:1764329684697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_map_fda.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_map_fda.sql:null:21b4364419be85f66c2dcf65a8c003e7990c4cd4:create

create table halodb.imdrf_map_fda (
    imdrf_code         varchar2(10 char),
    fda_code           number,
    ncit_code          varchar2(10 char),
    created_date       timestamp(6) default current_timestamp,
    modified_date      timestamp(6),
    nullified_date     timestamp(6),
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    imdrf_map_fda_id   number default halo.seq_imdrf_map_fda_pk.nextval not null enable
)
no inmemory
    parallel;

create unique index halodb.idx_imdrf_map_fda_pk on
    halodb.imdrf_map_fda (
        imdrf_map_fda_id
    );

alter table halodb.imdrf_map_fda
    add constraint imdrf_map_fda_pk
        primary key ( imdrf_map_fda_id )
            using index halodb.idx_imdrf_map_fda_pk enable;

