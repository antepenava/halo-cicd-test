-- liquibase formatted sql
-- changeset HALODB:1764329645091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_collection_x_prd.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_collection_x_prd.sql:null:63a047a64fefbda3452c4855f7c5e80363c5e591:create

create table halodb.gom_collection_x_prd (
    gom_collection_x_prd_id     number default halo.seq_gom_collection_x_prd_pk.nextval not null enable,
    master_id                   number not null enable,
    revision                    number not null enable,
    member_collection_master_id number,
    who_drug_code               varchar2(100 char),
    atc_code                    varchar2(100 char),
    selection_type              varchar2(10 char),
    path                        varchar2(20 char),
    category                    varchar2(100 char),
    scope                       varchar2(100 char),
    weight                      varchar2(100 char),
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.cns_gom_collection_x_prd_pk on
    halodb.gom_collection_x_prd (
        gom_collection_x_prd_id
    );

alter table halodb.gom_collection_x_prd
    add constraint cns_gom_collection_x_prd_pk
        primary key ( gom_collection_x_prd_id )
            using index halodb.cns_gom_collection_x_prd_pk enable;

