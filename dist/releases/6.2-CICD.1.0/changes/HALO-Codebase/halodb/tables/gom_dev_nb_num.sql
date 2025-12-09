-- liquibase formatted sql
-- changeset HALODB:1764329648253 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_nb_num.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_nb_num.sql:null:9d66211e7aee28a72b1646c8610a19ae6dda8dc3:create

create table halodb.gom_dev_nb_num (
    gom_dev_nb_num_id       number default halo.seq_gom_dev_nb_num_pk.nextval not null enable,
    dev_nb_type_id          number not null enable,
    gom_e2br3_g_k_device_id number not null enable,
    nb_num_value            varchar2(200 char),
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    created_date            timestamp(6) default current_timestamp not null enable,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_gom_dev_nb_num on
    halodb.gom_dev_nb_num (
        gom_dev_nb_num_id
    );

alter table halodb.gom_dev_nb_num
    add constraint pk_gom_dev_nb_num
        primary key ( gom_dev_nb_num_id )
            using index halodb.pk_gom_dev_nb_num enable;

