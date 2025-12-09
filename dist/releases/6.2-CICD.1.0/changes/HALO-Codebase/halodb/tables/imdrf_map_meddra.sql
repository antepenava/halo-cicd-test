-- liquibase formatted sql
-- changeset HALODB:1764329685013 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_map_meddra.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_map_meddra.sql:null:627ed0708e7b98bf89b90211e2bb5085942958eb:create

create table halodb.imdrf_map_meddra (
    imdrf_code          varchar2(10 char),
    meddra_code         number,
    created_date        timestamp(6) default current_timestamp,
    modified_date       timestamp(6),
    nullified_date      timestamp(6),
    last_modified_date  timestamp(6) default current_timestamp,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    imdrf_map_meddra_id number default halo.seq_imdrf_map_meddra_pk.nextval not null enable
)
no inmemory
    parallel;

create unique index halodb.idx_imdrf_map_meddra_pk on
    halodb.imdrf_map_meddra (
        imdrf_map_meddra_id
    );

alter table halodb.imdrf_map_meddra
    add constraint imdrf_map_meddra_pk
        primary key ( imdrf_map_meddra_id )
            using index halodb.idx_imdrf_map_meddra_pk enable;

