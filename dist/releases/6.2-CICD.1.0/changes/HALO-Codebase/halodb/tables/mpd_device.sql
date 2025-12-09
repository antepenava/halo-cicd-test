-- liquibase formatted sql
-- changeset HALODB:1764329704312 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_device.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_device.sql:null:f68b1dc51a4e3f0e7ace5efa82e2521ab7358a29:create

create table halodb.mpd_device (
    device_type_id                number,
    quantity_per_pkg              number,
    listing_num                   varchar2(60 char),
    model_num                     varchar2(100 char),
    sterility_indicator_flag      number,
    sterilisation_req_flag        number,
    dev_usage_count               number,
    availability                  varchar2(60 char),
    date_returned_to_mfr          date,
    implantable_flag              number,
    trademark_name                varchar2(300 char),
    sender_local_code             varchar2(60 char),
    mpd_device_id                 number default halo.seq_mpd_device_pk.nextval not null enable,
    master_id                     number not null enable,
    revision                      number not null enable,
    mah_org_id                    number,
    mpd_pi_id                     number,
    device_type_code              varchar2(60 char),
    device_sub_type_code          varchar2(60 char),
    device_sub_type_desc          varchar2(200 char),
    device_type_desc              varchar2(200 char),
    device_risk_classification_id number,
    sterilisation_method          varchar2(2000 char),
    custom_made_flag              number,
    measuring_flag                number,
    auth_type_id                  number,
    product_type_id               number,
    comment_device                varchar2(2000 char),
    mpd_st_source_id              number,
    udi                           varchar2(60 char),
    device_sub_type_id            number,
    device_identifier             varchar2(2000 char),
    active_flag                   number,
    registration_status_id        number,
    last_modified_date            timestamp(6) default current_timestamp,
    suppress_coding_flag          number(1, 0),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    halo_code                     varchar2(43 byte) generated always as ( 'DEV' || trim(to_char(master_id)) ) virtual
);

create unique index halodb.pk_mpd_device on
    halodb.mpd_device (
        mpd_device_id
    );

create unique index halodb.idx_mpd_device_mr on
    halodb.mpd_device (
        master_id,
        revision
    );

alter table halodb.mpd_device
    add constraint ak_mpd_device_master_rev
        unique ( master_id,
                 revision )
            using index halodb.idx_mpd_device_mr enable;

alter table halodb.mpd_device
    add constraint pk_mpd_device
        primary key ( mpd_device_id )
            using index halodb.pk_mpd_device enable;

