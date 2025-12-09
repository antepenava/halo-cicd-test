-- liquibase formatted sql
-- changeset HALODB:1764329665179 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_orgentities.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_orgentities.sql:null:346dde3e5889288d480185af413d5f1dc5cf1bec:create

create table halodb.gom_orgentities (
    orgentities_type                number,
    orgentities_agreementid         varchar2(255 char),
    orgentities_agreementdescr      varchar2(2000 char),
    orgentities_name                varchar2(1000 char),
    orgentities_address             varchar2(4000 char),
    orgentities_postal              varchar2(255 char),
    orgentities_city                varchar2(255 char),
    orgentities_country             number,
    orgentities_createtime          timestamp(6),
    orgentities_lastchanged         timestamp(6),
    orgentities_id                  number default halo.gom_process_master_seq.nextval,
    orgentities_changedby           number,
    orgentities_rep_destination     number,
    revision                        number default 1 not null enable,
    current_revision                number default 1,
    orgentities_phone               varchar2(255 char),
    orgentities_24h                 varchar2(255 char),
    orgentities_fax                 varchar2(100 char),
    orgentities_email               varchar2(255 char),
    orgentities_eu_obligations      number,
    orgentities_other_contacts      varchar2(2000 char),
    orgentities_url                 varchar2(1000 char),
    orgentities_blinded_identifier  varchar2(255 char),
    orgentities_benchmark_grouping  number,
    orgentities_email_clin          varchar2(255 char),
    orgentities_email_other         varchar2(255 char),
    orgentities_contract_no         varchar2(255 char),
    orgentities_roles_description   varchar2(4000 char),
    orgentities_product_families    varchar2(4000 char),
    orgentities_agreement_owner     number,
    orgentities_agreement_owner_ty  number,
    agreement_start_date            date,
    agreement_stop_date             date,
    master_agreement_start_date     date,
    master_agreement_late_reason    varchar2(4000 char),
    agreement_version               number,
    agreement_appendix_update       varchar2(4000 char),
    agreement_template              number,
    agreement_template_version      number,
    orgentities_no_agreement        number,
    agreement_location              number,
    orgentities_no_agreement_desc   varchar2(4000 char),
    agreement_contract_owner        varchar2(255 char),
    e2b_identifier                  varchar2(100 char),
    e2b_organization                varchar2(60 char),
    e2b_department                  varchar2(60 char),
    e2b_title                       varchar2(10 char),
    e2b_givenname                   varchar2(35 char),
    e2b_middlename                  varchar2(15 char),
    e2b_familyname                  varchar2(35 char),
    e2b_streetaddress               varchar2(40 char),
    e2b_city                        varchar2(35 char),
    e2b_state                       varchar2(35 char),
    e2b_postcode                    varchar2(15 char),
    e2b_countrycode                 varchar2(2 char),
    e2b_tel                         varchar2(33 char),
    e2b_telextension                varchar2(5 char),
    e2b_telcountrycode              varchar2(3 char),
    e2b_fax                         varchar2(33 char),
    e2b_faxextension                varchar2(5 char),
    e2b_faxcountrycode              varchar2(3 char),
    e2b_emailaddress                varchar2(100 char),
    e2b_type                        number(1, 0),
    sender_local_code               varchar2(60 char),
    orgentities_product_description varchar2(4000 char),
    halo_code                       varchar2(43 byte) generated always as ( 'ORG' || trim(to_char(orgentities_id)) ) virtual,
    parent_id                       number,
    comment_org                     varchar2(2000 char),
    agreement_stop_date_actual      date,
    orgentities_state               varchar2(255 char),
    orgentities_name_cleaned        varchar2(2000 char),
    mpd_st_source_id                number,
    last_modified_date              timestamp(6) default current_timestamp not null enable,
    outb_file_prefix_id             number,
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_orgentities_id              number default ( halo.gom_orgentities_seq.nextval ) not null enable
)
    parallel;

create unique index halodb.pk_gom_orgentities on
    halodb.gom_orgentities (
        orgentities_id,
        revision
    );

alter table halodb.gom_orgentities
    add constraint pk_gom_orgentities
        primary key ( orgentities_id,
                      revision )
            using index halodb.pk_gom_orgentities enable;

