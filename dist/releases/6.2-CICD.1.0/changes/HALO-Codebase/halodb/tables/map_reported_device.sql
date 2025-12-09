-- liquibase formatted sql
-- changeset HALODB:1764329686114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\map_reported_device.sql
-- sqlcl_snapshot src/database/halodb/tables/map_reported_device.sql:null:72496355d506e68117dc926d4eb4e4958d9f8499:create

create table halodb.map_reported_device (
    map_reported_device_id    number default halo.seq_map_reported_device_pk.nextval,
    mpd_pi_id                 number,
    origin                    varchar2(60 char),
    devid                     varchar2(60 char),
    trademark_name            varchar2(1500 char),
    product_name              varchar2(1500 char),
    model_num                 varchar2(300 char),
    description               varchar2(1500 char),
    catalog_ref_num           varchar2(60 char),
    udi_di                    varchar2(60 char),
    udi_pi                    varchar2(60 char),
    udi_di_basic              varchar2(60 char),
    udi_di_unit_use           varchar2(60 char),
    nomenclature_system       varchar2(60 char),
    nomenclature_system_other varchar2(60 char),
    nomenclature_code         varchar2(60 char),
    dev_class                 varchar2(500 char),
    mfr_org_name              varchar2(1500 char),
    mfr_org_name_cleaned      varchar2(1500 char),
    count_instances           number,
    count_incidents           number,
    first_reported            date,
    created_date              timestamp(6) default current_timestamp,
    modified_date             timestamp(6),
    mig_coded_level           varchar2(5 char),
    mig_coded_code            varchar2(60 char),
    stage_coded               number,
    top_suggestion            varchar2(1500 char),
    simhash                   number,
    all_terms                 varchar2(1500 char),
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    )
);

create unique index halodb.idx_map_reported_device_pk on
    halodb.map_reported_device (
        map_reported_device_id
    );

alter table halodb.map_reported_device
    add constraint map_reported_device_pk
        primary key ( map_reported_device_id )
            using index halodb.idx_map_reported_device_pk enable;

