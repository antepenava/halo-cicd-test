create index halodb.idx_meddra_seq_soc_term_mv on
    halodb.meddra_seq_soc_term (
        meddra_version
    );


-- sqlcl_snapshot {"hash":"cb6fe8106cb2fdf667a4028aff3d2a567f59312e","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_TERM_MV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_TERM_MV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}