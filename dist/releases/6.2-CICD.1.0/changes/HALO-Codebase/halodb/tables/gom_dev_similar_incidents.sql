-- liquibase formatted sql
-- changeset HALODB:1764329648670 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_similar_incidents.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_similar_incidents.sql:null:eaf374fa4fc78becc6ccc66ce9697405d95cb94f:create

create table halodb.gom_dev_similar_incidents (
    gom_dev_similar_incidents_id          number default halo.seq_gom_dev_similar_incidents_pk.nextval not null enable,
    master_id                             number not null enable,
    revision                              number not null enable,
    event_id                              number not null enable,
    other_repg_codes_text                 varchar2(2000 char),
    md_codes_choice1_code                 varchar2(50 char),
    md_codes_choice1_term                 varchar2(50 char),
    root_cause_codes_choice1_code         varchar2(50 char),
    root_cause_codes_choice1_term         varchar2(50 char),
    other_in_house_codes                  number,
    other_in_house_codes_text             varchar2(2000 char),
    other_repg_codes_flag                 number,
    similar_variant                       varchar2(1016 char),
    similar_variant_details               varchar2(4000 char),
    number_based_on                       varchar2(1016 char),
    number_based_on_other_narrative       clob,
    how_were_determined                   varchar2(4000 char),
    created_date                          timestamp(6) default current_timestamp not null enable,
    imdrf_codes_annex_a_flag              number,
    imdrf_codes_annex_c_flag              number,
    last_modified_date                    timestamp(6) default current_timestamp not null enable,
    entity_id                             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    similar_variant_details_local         varchar2(4000 char),
    number_based_on_other_narrative_local clob,
    how_were_determined_local             varchar2(4000 char)
);

create unique index halodb.pk_gom_dev_similar_incidents on
    halodb.gom_dev_similar_incidents (
        gom_dev_similar_incidents_id
    );

alter table halodb.gom_dev_similar_incidents
    add constraint pk_gom_dev_similar_incidents
        primary key ( gom_dev_similar_incidents_id )
            using index halodb.pk_gom_dev_similar_incidents enable;

