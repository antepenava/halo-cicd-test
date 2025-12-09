-- liquibase formatted sql
-- changeset HALODB:1764329655642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_d_9_2_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_d_9_2_r.sql:null:8a16327d46632865fc6aebce272bc01dfe4e8e1e:create

create table halodb.gom_e2br3_d_9_2_r (
    d_9_2_r_1a           varchar2(4 char),
    d_9_2_r_1b           number(8, 0),
    d_9_2_r_2            varchar2(250 char),
    master_id            number,
    revision             number,
    id                   number default halo.gom_e2br3_d_9_2_r_seq.nextval,
    seq_num              number,
    d_9_2_r_1b_pt_code   number,
    d_9_2_r_1b_hlt_code  number,
    d_9_2_r_1b_hlgt_code number,
    d_9_2_r_1b_soc_code  number,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    d_9_2_r_locallang    varchar2(12 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    d_9_2_r_2_local      varchar2(1000 char)
);

create unique index halodb.idx_adr_patient_death_cause_pk on
    halodb.gom_e2br3_d_9_2_r (
        id
    );

alter table halodb.gom_e2br3_d_9_2_r
    add constraint adr_patient_death_cause_pk
        primary key ( id )
            using index halodb.idx_adr_patient_death_cause_pk enable;

alter table halodb.gom_e2br3_d_9_2_r
    add constraint cns_gom_e2br3_d_9_2_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_d_9_2_r
    add constraint cns_gom_e2br3_d_9_2_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_d_9_2_r
    add constraint gom_e2br3_d_9_2_r_id_nn check ( id is not null ) enable;

