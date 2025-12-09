-- liquibase formatted sql
-- changeset HALODB:1764329686272 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\map_reported_term.sql
-- sqlcl_snapshot src/database/halodb/tables/map_reported_term.sql:null:368f4bd1fd1775be58f265e7170e2372c291e8b4:create

create table halodb.map_reported_term (
    mpd_pi_id             number,
    reported_drug_name    varchar2(1500 char),
    reported_auth_num     varchar2(35 char),
    reported_auth_country varchar2(3 char),
    reported_phpid        varchar2(60 char),
    reported_mpid         varchar2(60 char),
    reported_company      varchar2(60 char),
    scientific_code       varchar2(1500 char),
    stage_coded           number,
    created_date          timestamp(6) default current_timestamp,
    modified_date         timestamp(6),
    term_type_id          number,
    count_instances       number,
    count_icsrs           number,
    first_reported        date,
    reported_prd_type_id  number,
    mig_coded_level       varchar2(5 char),
    origin                varchar2(60 char),
    mig_coded_code        varchar2(60 char),
    map_reported_term_id  number default halo.seq_map_reported_term_pk.nextval,
    reported_drug_name_cn varchar2(1500 char),
    invented_name         varchar2(1500 char),
    scientific_name       varchar2(1500 char),
    trademark_name        varchar2(1500 char),
    strength_name         varchar2(1500 char),
    pharm_form_name       varchar2(1500 char),
    top_suggestion        varchar2(4000 char),
    simhash               number,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    whodd_med_prod_id     varchar2(10 char),
    whodd_drug_code       varchar2(100 char),
    whodd_stage_coded     number,
    whodd_version         varchar2(100 char),
    language_code         varchar2(10 char),
    whodd_link_kr_mpid    varchar2(100 char),
    whodd_link_kr_version varchar2(100 char)
);

create unique index halodb.idx_map_reported_term_pk on
    halodb.map_reported_term (
        map_reported_term_id
    );

alter table halodb.map_reported_term
    add constraint map_reported_term_pk
        primary key ( map_reported_term_id )
            using index halodb.idx_map_reported_term_pk enable;

