-- liquibase formatted sql
-- changeset HALODB:1764329641026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_collection_x_collection.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_collection_x_collection.sql:null:68853e010de2bb6de176489bbe33d8289dc23e7b:create

create table halodb.gmdn_collection_x_collection (
    collection_id                   number not null enable,
    collection_revision             number not null enable,
    gmdn_collection                 number not null enable,
    last_modified_date              timestamp(6) default current_timestamp not null enable,
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gmdn_collection_x_collection_id number default halo.seq_gmdn_collection_x_collection_pk.nextval not null enable
);

create unique index halodb.pk_gmdn_col_x_col on
    halodb.gmdn_collection_x_collection (
        collection_id,
        collection_revision,
        gmdn_collection
    );

alter table halodb.gmdn_collection_x_collection
    add constraint pk_gmdn_col_x_col
        primary key ( collection_id,
                      collection_revision,
                      gmdn_collection )
            using index halodb.pk_gmdn_col_x_col enable;

