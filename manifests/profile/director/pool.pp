# == Class: bareos::profile::director::pool
# Some default pools
$full_volume_retention = lookup('role::bareos::slo::tape_reuse_after_days')

class bareos::profile::director::pool {
  bareos::director::pool { 'Differential':
    pool_type        => 'Backup',
    recycle          => true,
    auto_prune       => true,
    volume_retention => '90 days',
    label_format     => 'Differential-',
    cleaning_prefix  => 'CLN',
  }

  bareos::director::pool { 'Full':
    pool_type        => 'Backup',
    recycle          => true,
    auto_prune       => true,
    volume_retention => "'${full_volume_retention} days'",
    label_format     => 'Full-',
    cleaning_prefix  => 'CLN',
  }

  bareos::director::pool { 'Incremental':
    pool_type        => 'Backup',
    recycle          => true,
    auto_prune       => true,
    volume_retention => '30 days',
    label_format     => 'Incremental-',
    cleaning_prefix  => 'CLN',
  }

  bareos::director::pool { 'Scratch':
    pool_type       => 'Scratch',
    cleaning_prefix => 'CLN',
  }
}
