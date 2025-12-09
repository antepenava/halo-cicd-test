create unique index halodb.idx_mpd_pi_inspecific_term_unq on
    halodb.mpd_pi_inspecific_term (
        inspecific_term,
        nullified_date
    );


-- sqlcl_snapshot {"hash":"817a6b14a7c11b0427c3c54073eb38427b875a99","type":"INDEX","name":"IDX_MPD_PI_INSPECIFIC_TERM_UNQ","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_INSPECIFIC_TERM_UNQ</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_INSPECIFIC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INSPECIFIC_TERM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>NULLIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}