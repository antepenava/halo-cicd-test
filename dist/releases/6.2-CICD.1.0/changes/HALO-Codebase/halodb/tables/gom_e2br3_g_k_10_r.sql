-- liquibase formatted sql
-- changeset HALODB:1764329657806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_g_k_10_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_g_k_10_r.sql:null:f25956874544f91c41070227c782a75ac573d42c:create

create table halodb.gom_e2br3_g_k_10_r (
    id                 number default halo.gom_e2br3_g_k_10_r_seq.nextval,
    master_id          number,
    revision           number,
    g_k_10_r           number(2, 0),
    product_id         number,
    seq_num            number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_adr_drug_additional_pk on
    halodb.gom_e2br3_g_k_10_r (
        id
    );

alter table halodb.gom_e2br3_g_k_10_r
    add constraint adr_drug_additional_pk
        primary key ( id )
            using index halodb.idx_adr_drug_additional_pk enable;

alter table halodb.gom_e2br3_g_k_10_r
    add constraint cns_gom_e2br3_g_k_10_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_g_k_10_r
    add constraint cns_gom_e2br3_g_k_10_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_g_k_10_r
    add constraint gom_e2br3_g_k_10_r_id_nn check ( id is not null ) enable;

