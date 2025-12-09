-- liquibase formatted sql
-- changeset HALODB:1764329703666 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_similar_incidents.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_similar_incidents.sql:null:bd820de903af71981b73caf6e3e30e45d55935a5:create

create table halodb.mir_similar_incidents (
    mir_similar_incidents_id                  number default halo.seq_mir_similar_incidents_pk.nextval not null enable,
    mir_time_period_sid_id                    number,
    mir_time_period_n1_sid_id                 number,
    mir_time_period_n2_sid_id                 number,
    mir_time_period_n3_sid_id                 number,
    similar_inc_other_repg_codes_text         varchar2(2000 char),
    similar_inc_md_codes_choice1_code         varchar2(50 char),
    similar_inc_md_codes_choice1_term         varchar2(50 char),
    similar_inc_root_cause_codes_choice1_code varchar2(50 char),
    similar_inc_root_cause_codes_choice1_term varchar2(50 char),
    similar_inc_other_in_house_codes_text     varchar2(2000 char),
    similar_variant                           varchar2(254 char),
    similar_variant_details                   varchar2(4000 char),
    number_based_on                           varchar2(254 char),
    number_based_on_other_narrative           clob,
    how_were_determined                       varchar2(2000 char),
    master_id                                 number not null enable,
    revision                                  number not null enable,
    created_date                              timestamp(6) default current_timestamp not null enable,
    similar_inc_imdrf_codes_annex_a_flag      number,
    similar_inc_imdrf_codes_annex_c_flag      number,
    similar_inc_other_repg_codes_flag         number,
    similar_inc_other_in_house_codes          number,
    last_modified_date                        timestamp(6) default current_timestamp not null enable,
    entity_id                                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_similar_incidents on
    halodb.mir_similar_incidents (
        mir_similar_incidents_id
    );

alter table halodb.mir_similar_incidents
    add constraint pk_mir_similar_incidents
        primary key ( mir_similar_incidents_id )
            using index halodb.pk_mir_similar_incidents enable;

