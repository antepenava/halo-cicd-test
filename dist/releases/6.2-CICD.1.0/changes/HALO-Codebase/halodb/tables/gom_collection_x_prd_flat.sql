-- liquibase formatted sql
-- changeset HALODB:1764329645404 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_collection_x_prd_flat.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_collection_x_prd_flat.sql:null:d0cb8da42c9ff3965268f452fcb6e29c03dab8ad:create

create table halodb.gom_collection_x_prd_flat (
    gom_collection_x_prd_flat_id number default halo.seq_gom_collection_x_prd_flat_pk.nextval not null enable,
    gom_collection_x_prd_id      number,
    master_id                    number not null enable,
    revision                     number not null enable,
    who_drug_code                varchar2(100 char),
    selection_type               varchar2(10 char),
    indiv_scope                  number,
    orig_code                    varchar2(100 char),
    orig_level                   varchar2(100 char),
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.cns_gom_collection_x_prd_flat_pk on
    halodb.gom_collection_x_prd_flat (
        gom_collection_x_prd_flat_id
    );

alter table halodb.gom_collection_x_prd_flat
    add constraint cns_gom_collection_x_prd_flat_pk
        primary key ( gom_collection_x_prd_flat_id )
            using index halodb.cns_gom_collection_x_prd_flat_pk enable;

