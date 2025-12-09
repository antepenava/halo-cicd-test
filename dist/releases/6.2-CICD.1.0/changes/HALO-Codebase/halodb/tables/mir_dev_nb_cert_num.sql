-- liquibase formatted sql
-- changeset HALODB:1764329696849 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_dev_nb_cert_num.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_dev_nb_cert_num.sql:null:e5e7a901ccaf8476fa08134d3496731f4c545c55:create

create table halodb.mir_dev_nb_cert_num (
    mir_dev_nb_cert_num_id number default halo.seq_mir_dev_nb_cert_num_pk.nextval not null enable,
    mir_device_info_id     number not null enable,
    nb_cert_num_value      varchar2(50 char),
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_dev_nb_cert_num on
    halodb.mir_dev_nb_cert_num (
        mir_dev_nb_cert_num_id
    );

alter table halodb.mir_dev_nb_cert_num
    add constraint pk_mir_dev_nb_cert_num
        primary key ( mir_dev_nb_cert_num_id )
            using index halodb.pk_mir_dev_nb_cert_num enable;

