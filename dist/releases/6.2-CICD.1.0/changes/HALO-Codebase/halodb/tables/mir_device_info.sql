-- liquibase formatted sql
-- changeset HALODB:1764329698362 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_device_info.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_device_info.sql:null:14154e20bc368d999418424284752dd057299e65:create

create table halodb.mir_device_info (
    mir_device_info_id          number default halo.seq_mir_device_info_pk.nextval not null enable,
    mir_device_class_ivdr_id    number,
    mir_device_class_mdr_id     number,
    udi_di                      varchar2(50 char),
    udi_pi                      varchar2(50 char),
    udi_di_basic                varchar2(50 char),
    udi_di_unit_use             varchar2(50 char),
    nomenclature_system         varchar2(254 char),
    nomenclature_system_other   varchar2(50 char),
    nomenclature_code           varchar2(50 char),
    trademark_name              varchar2(4000 char),
    dev_description             varchar2(4000 char),
    model_num                   varchar2(2000 char),
    catalog_ref_num             varchar2(2000 char),
    serial_num                  varchar2(2000 char),
    lot_batch_num               varchar2(2000 char),
    dev_software_ver            varchar2(50 char),
    dev_firmware_ver            varchar2(50 char),
    dev_mfr_date                date,
    dev_expiry_date             date,
    implanted_date_from         date,
    implanted_date_to           date,
    explanted_date_from         date,
    explanted_date_to           date,
    implant_facility_name       varchar2(200 char),
    explant_facility_name       varchar2(200 char),
    implant_duration_years      number(*, 0),
    implant_duration_days       number(*, 0),
    implant_duration_months     number(*, 0),
    dev_market_date_year        number(*, 0),
    dev_market_date_month       number(*, 0),
    dev_market_date_type        varchar2(254 char),
    dev_class                   varchar2(254 char),
    dev_class_mdd               varchar2(254 char),
    dev_class_ivdd              varchar2(254 char),
    dev_class_mdr               varchar2(254 char),
    dev_class_ivdr              varchar2(254 char),
    dev_accessories             varchar2(2000 char),
    dev_associated              varchar2(2000 char),
    ce_mark                     varchar2(50 char),
    certifying_auth             varchar2(50 char),
    certifying_auth_num         varchar2(50 char),
    defective_qty               number,
    master_id                   number not null enable,
    revision                    number not null enable,
    created_date                timestamp(6) default current_timestamp not null enable,
    trademark_name_override     varchar2(4000 char),
    dev_description_override    varchar2(4000 char),
    model_num_override          varchar2(2000 char),
    map_reported_device_id      number,
    br_implant_surgeon          varchar2(50 char),
    br_explant_surgeon          varchar2(50 char),
    breast_ipi                  varchar2(50 char),
    covid_related_flag          number,
    ivd_device_desc             varchar2(200 char),
    product_name                varchar2(4000 char),
    devid_target_override       varchar2(60 char),
    implant_filler              varchar2(200 char),
    implant_profile             varchar2(200 char),
    product_name_override       varchar2(4000 char),
    nomenclature_code_text      varchar2(50 char),
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    nomenclature_ct             varchar2(200 char),
    device_last_maintained_date date,
    explant_indication          varchar2(200 char),
    implant_volume              varchar2(50 char),
    catalog_ref_num_override    varchar2(2000 char),
    udi_override                varchar2(4000 char),
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    udi_issuing_entity          varchar2(50 char)
);

create unique index halodb.pk_mir_device_info on
    halodb.mir_device_info (
        mir_device_info_id
    );

alter table halodb.mir_device_info
    add constraint cns_mir_device_info_created_date_nn check ( created_date is not null ) enable;

alter table halodb.mir_device_info
    add constraint pk_mir_device_info
        primary key ( mir_device_info_id )
            using index halodb.pk_mir_device_info enable;

