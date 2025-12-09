-- liquibase formatted sql
-- changeset HALODB:1764329706300 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_license.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_license.sql:null:ec9c4b1034b76691585bf5edcb1badb0215df4a1:create

create table halodb.mpd_mp_license (
    master_id                        number not null disable,
    revision                         number not null disable,
    application_num                  varchar2(100 char),
    application_type_id              number,
    application_date                 date,
    auth_country_code                varchar2(3 char),
    auth_date                        date,
    auth_num                         varchar2(100 char),
    auth_procedure_id                number,
    auth_procedure                   varchar2(100 char),
    auth_procedure_start_date        date,
    auth_procedure_end_date          date,
    auth_status_id                   number,
    auth_jurisdiction                varchar2(100 char),
    trade_name                       varchar2(100 char),
    legal_basis_id                   number,
    validity_period_start_date       date,
    validity_period_end_date         date,
    exclusivity_start_date           date,
    exclusivity_end_date             date,
    first_authorised_date            date,
    international_birth_date         date,
    mah_org_id                       number,
    marketing_status_id              number,
    marketing_start_date             date,
    marketing_stop_date              date,
    risk_of_supply_shortage_flag     number,
    risk_of_supply_shortage_comments varchar2(2000 char),
    withdrawal_date                  date,
    sender_local_code                varchar2(60 char),
    mpd_mp_license_id                number default halo.seq_mpd_mp_license_pk.nextval not null disable,
    comment_license                  varchar2(2000 char),
    mpd_st_source_id                 number,
    whodrug_mpid                     number,
    last_modified_date               timestamp(6) default current_timestamp,
    product_type_id                  number,
    suppress_coding_flag             number(1, 0),
    entity_id                        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    halo_code                        varchar2(43 byte) generated always as ( 'LIC' || trim(to_char(master_id)) ) virtual,
    mpd_pi_id                        number
);

alter table halodb.mpd_mp_license add constraint ak_mpd_mp_license unique ( master_id,
                                                                            revision ) disable;

