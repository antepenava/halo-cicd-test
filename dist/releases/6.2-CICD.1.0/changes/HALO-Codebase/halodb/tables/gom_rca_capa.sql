-- liquibase formatted sql
-- changeset HALODB:1764329669484 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rca_capa.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rca_capa.sql:null:aa326a2ba74d7117b6373d66a560c64230aab07d:create

create table halodb.gom_rca_capa (
    id                 number default halo.seq_gom_rca_capa_pk.nextval not null enable,
    master_id          number,
    revision           number,
    rca_narrative      clob,
    capa_narrative     clob,
    reviewed_flag      number,
    rca_conducted_flag number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.pk_gom_rca_capa on
    halodb.gom_rca_capa (
        id
    );

alter table halodb.gom_rca_capa
    add constraint gom_rca_capa_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_rca_capa
    add constraint gom_rca_capa_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_rca_capa
    add constraint pk_gom_rca_capa
        primary key ( id )
            using index halodb.pk_gom_rca_capa enable;

