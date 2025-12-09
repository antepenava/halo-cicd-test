-- liquibase formatted sql
-- changeset HALODB:1764329698890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_device_info_gmdn_cts.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_device_info_gmdn_cts.sql:null:21ee0b954ac044ecff2c260e641d0b9c687bd225:create

create table halodb.mir_device_info_gmdn_cts (
    mir_device_info_gmdn_cts_id number default halo.seq_mir_device_info_gmdn_cts_pk.nextval not null enable,
    mir_device_info_id          number not null enable,
    gmdn_ct_id                  number,
    gmdn_ct_code                varchar2(60 char),
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    seq_significance            number,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_device_info_gmdn_cts on
    halodb.mir_device_info_gmdn_cts (
        mir_device_info_gmdn_cts_id
    );

alter table halodb.mir_device_info_gmdn_cts
    add constraint pk_mir_device_info_gmdn_cts
        primary key ( mir_device_info_gmdn_cts_id )
            using index halodb.pk_mir_device_info_gmdn_cts enable;

