-- liquibase formatted sql
-- changeset HALODB:1764329642426 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_x_collection.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_x_collection.sql:null:56a7756c87a4cfea0356fee7f7f7c88698371266:create

create table halodb.gmdn_x_collection (
    collection_id        number not null enable,
    collection_revision  number not null enable,
    gmdn_code            number not null enable,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gmdn_x_collection_id number default halo.seq_gmdn_x_collection_pk.nextval not null enable
);

create unique index halodb.pk_gmdn_x_collection on
    halodb.gmdn_x_collection (
        collection_id,
        collection_revision,
        gmdn_code
    );

alter table halodb.gmdn_x_collection
    add constraint pk_gmdn_x_collection
        primary key ( collection_id,
                      collection_revision,
                      gmdn_code )
            using index halodb.pk_gmdn_x_collection enable;

