create index halodb.idx_meddra_seq_soc_term_soc_abbrev on
    halodb.meddra_seq_soc_term (
        soc_abbrev
    );


-- sqlcl_snapshot {"hash":"854feb272f46e17ad5452c3351ebc942bed623d0","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_TERM_SOC_ABBREV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_TERM_SOC_ABBREV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_ABBREV</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}