-- liquibase formatted sql
-- changeset HALODB:1764329654666 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_d_7_1_r.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_d_7_1_r.sql:null:94992cf23fa594f895eec4ae27f231f1d96b36fe:create

create table halodb.gom_e2br3_d_7_1_r (
    d_7_1_r_1a           varchar2(4 char),
    d_7_1_r_1b           number,
    d_7_1_r_2            varchar2(20 char),
    d_7_1_r_3            varchar2(5 char),
    d_7_1_r_4            varchar2(20 char),
    d_7_1_r_5            varchar2(2000 char),
    d_7_1_r_6            varchar2(5 char),
    master_id            number,
    revision             number,
    id                   number default halo.gom_e2br3_d_7_1_r_seq.nextval,
    seq_num              number,
    d_7_1_r_1b_pt_code   number,
    d_7_1_r_1b_hlt_code  number,
    d_7_1_r_1b_hlgt_code number,
    d_7_1_r_1b_soc_code  number,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    d_7_1_r_locallang    varchar2(8 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    d_7_1_r_5_local      varchar2(4000 char)
);

create unique index halodb.idx_adr_patient_medical_hist_pk on
    halodb.gom_e2br3_d_7_1_r (
        id
    );

alter table halodb.gom_e2br3_d_7_1_r
    add constraint adr_patient_medical_hist_pk
        primary key ( id )
            using index halodb.idx_adr_patient_medical_hist_pk enable;

alter table halodb.gom_e2br3_d_7_1_r
    add constraint cns_gom_e2br3_d_7_1_r_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_d_7_1_r
    add constraint cns_gom_e2br3_d_7_1_r_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_d_7_1_r
    add constraint gom_e2br3_d_7_1_r_id_nn check ( id is not null ) enable;

