-- liquibase formatted sql
-- changeset HALODB:1764329643599 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_agreements.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_agreements.sql:null:307098e480533cf68ff74560de5c0d0085746d18:create

create table halodb.gom_agreements (
    agreement_type                       number,
    agreement_id                         varchar2(255 char),
    agreement_descr                      varchar2(2000 char),
    agreement_name                       varchar2(1000 char),
    master_id                            number,
    revision                             number default 1 not null enable,
    current_revision                     number default 1,
    agreement_phone                      varchar2(255 char),
    agreement_24h                        varchar2(255 char),
    agreement_fax                        varchar2(100 char),
    agreement_email                      varchar2(255 char),
    agreement_eu_obligations             number,
    agreement_other_contacts             varchar2(2000 char),
    agreement_url                        varchar2(1000 char),
    agreement_blinded_identifier         varchar2(255 char),
    agreement_email_clin                 varchar2(255 char),
    agreement_email_other                varchar2(255 char),
    agreement_contract_no                varchar2(255 char),
    agreement_roles_description          varchar2(4000 char),
    agreement_product_families           varchar2(4000 char),
    agreement_owner                      number,
    agreement_owner_type                 number,
    agreement_start_date                 date,
    agreement_stop_date                  date,
    master_agreement_start_date          date,
    master_agreement_late_reason         varchar2(4000 char),
    agreement_version                    number,
    agreement_appendix_update            varchar2(4000 char),
    agreement_template                   number,
    agreement_template_version           number,
    agreement_no_agreement               number,
    agreement_location                   number,
    agreement_no_agreement_desc          varchar2(4000 char),
    agreement_contract_owner             varchar2(255 char),
    sender_local_code                    varchar2(60 char),
    agreement_product_description        varchar2(4000 char),
    agreement_type_list                  varchar2(4000 char),
    company_id_list                      varchar2(4000 char),
    agreement_status_business_rel        number,
    agreement_stop_date_actual           date,
    agreement_address                    varchar2(4000 char),
    agreement_contact_info               varchar2(4000 char),
    orgentities_agreement_reconciliation number,
    last_modified_date                   timestamp(6) default current_timestamp,
    entity_id                            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    halo_code                            varchar2(43 byte) generated always as ( 'ORG' || trim(to_char(master_id)) ) virtual,
    gom_agreements_id                    number default ( halo.seq_gom_agreements_pk.nextval ) not null enable,
    agreement_master_pva                 number
);

create unique index halodb.pk_gom_agreement on
    halodb.gom_agreements (
        master_id,
        revision
    );

alter table halodb.gom_agreements
    add constraint gom_agreements_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_agreements
    add constraint pk_gom_agreement
        primary key ( master_id,
                      revision )
            using index halodb.pk_gom_agreement enable;

