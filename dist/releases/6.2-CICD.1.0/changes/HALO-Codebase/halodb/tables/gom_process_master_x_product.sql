-- liquibase formatted sql
-- changeset HALODB:1764329668545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_x_product.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_x_product.sql:null:71c922d349226c539f4dd901dd5eb1e0c32e0fca:create

create table halodb.gom_process_master_x_product (
    oxp_id             number default halo.seq_gom_process_master_x_product_pk.nextval,
    gxp_master_id      number not null enable,
    gxp_product_id     number not null enable,
    gxp_revision       number default 1 not null enable,
    mah                varchar2(500 char),
    databaseholder     number,
    joint_escalation   number,
    ccsi_in_place      number,
    countries          varchar2(2000 char),
    last_modified_date timestamp(6) default current_timestamp,
    blinding_status    number,
    product_type       number,
    study_arm          number,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_process_master_x_product_pk on
    halodb.gom_process_master_x_product (
        oxp_id
    );

alter table halodb.gom_process_master_x_product
    add constraint gom_process_master_x_product_pk
        primary key ( oxp_id )
            using index halodb.gom_process_master_x_product_pk enable;

