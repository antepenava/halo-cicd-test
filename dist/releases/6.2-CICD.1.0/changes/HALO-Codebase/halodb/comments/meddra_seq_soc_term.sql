-- liquibase formatted sql
-- changeset halodb:1764246567494 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_soc_term.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_soc_term.sql:null:5c92d52dd9a89996f0f262e7e05d81560b01e9f7:create

comment on column halodb.meddra_seq_soc_term.soc_abbrev is
    'System Organ Class abbreviation';

comment on column halodb.meddra_seq_soc_term.soc_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_soc_term.soc_code is
    '8-digit code to identify the System Organ Class';

comment on column halodb.meddra_seq_soc_term.soc_costart_sym is
    'Symbol allocated by the COSTART terminology';

comment on column halodb.meddra_seq_soc_term.soc_harts_code is
    'Code allocated by the HARTS terminology';

comment on column halodb.meddra_seq_soc_term.soc_icd10_code is
    'Code allocated by the 10th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_soc_term.soc_icd9cm_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, Clinical Modification';

comment on column halodb.meddra_seq_soc_term.soc_icd9_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_soc_term.soc_jart_code is
    'Code allocated by the J-ART terminology';

comment on column halodb.meddra_seq_soc_term.soc_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_soc_term.soc_name is
    'Full name of the System Organ Class';

comment on column halodb.meddra_seq_soc_term.soc_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy.';

comment on column halodb.meddra_seq_soc_term.soc_whoart_code is
    'Code allocated by the WHO-ART terminology';

