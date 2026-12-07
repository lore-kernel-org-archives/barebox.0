Delivery-date: Mon, 07 Dec 2026 14:48:22 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaZ4o-007Jht-2e
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 14:48:22 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 355B22020B9
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 14:48:18 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=u6eKcMCm;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0ex7uJYT;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796651298;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=B1dDXSZGRztxfPq76k//iYLKro8ytaq5iRtR4ezq0Ug=;
	b=hDJVjz8IkRHXqG7hv2TxGgHHGaUS+9cWWurLZCbAk2hfwgyJEqlmbU7ilXYQ4EyE6zKiJc
	vAYiHGd19QREYtj+EqHYP+A43Elu44b7nnhMEUTKid2y95eBAt9Tb9KYSYGrJkPYmC0z5k
	xQ4cYhe1FkuSFxx+bGBGSwo3hRxPdU5wPGahfgLj7+xn7cQNRDI4E2fBoYzl+M2GtT2Bg9
	4Gvx+Km57q69G6mC4euUOnIdb3+60s4MAgPDEoEcTqNsxri+MIHubfNIjBOt8nLQa6YBn8
	1QEhxHgdeS28+6HHRWk9/iCbCaYS1KP/JO1pjWBTgGEjrZbsE+jOJeQwY76NQw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796651298; a=rsa-sha256;
	cv=none;
	b=R5cM2AjldHuWmnYX8mR/hVI0eIlX9Cs0JLOviiWpIqrUXtSfSiCvUCCi+EMdyBt7hM6qD5
	3MuYFYNMC3hSYDW4DA8V9gh2Q0UO0hRPdpMlFiMRt1QyDYf1MtYUsCqiPDamGhEoU2XFX2
	MpUO8Jh7hKlbZOl5Bs1Fe+xwKx0XWaUwL4mMGjUkv99xk8I2MGC3k286+Cjtw3tj1wHL4y
	6RtBgj7w5d3cr9FeRebA+NwAOGzVg9F47MMt0gTbZE3L+mg/+PhbEr6vV0HGKGhH7Y7bqF
	ZPowvzXZAwGM4JSr1sPIjM8bGE0mlQ2HCdY47RlasuC+LvOAeGX0qPCFNp+EhQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=u6eKcMCm;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0ex7uJYT;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B1dDXSZGRztxfPq76k//iYLKro8ytaq5iRtR4ezq0Ug=; b=u6eKcMCmAoNp3Q2xVGQQfh5Vhd
	CnpDsPMhgrJGaGitknD1dlvtR0KWGuVTzCSw/Sa74MfDV9uKgUH6iCUf8ZbpJYE+KphyLO0vsCEB0
	tJavTvVxNPN9OxvRHA8NK7JKDFF5C1P3L0fy93/5fucGH2juS1syNbrydJA5uHAFcUcrnmbO04npF
	HLEFOYXSWnRMbSC9JC0UoorfiYgI8dqis/7iIJmu8ITu9ukVabeKjMdZVSnTVhJY3RGr1QAnGJ8CD
	980wXG4X3L0sWURU5vuzp1kJ+4FiubmShzEcNnArl9KiJFdbmXdCpoTk1Xhg4gtLT6xIIwJBZsY3o
	/BbM/3Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ3X-00000005r5C-27AU;
	Mon, 07 Dec 2026 13:47:03 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ3U-00000005r3T-23iR
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 13:47:01 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2809649f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651217; x=1797256017; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B1dDXSZGRztxfPq76k//iYLKro8ytaq5iRtR4ezq0Ug=;
        b=0ex7uJYTYv4TGQnnBQhQeguIbr4jDlpGiB4b0XaLYw58bO7V7K1RZnY8jqNm14I//N
         vOUo9YgkIumCTiVIvrGw+JPwg1eKFkS3LSo5mDZUxK9GzMfRx8oyBREj+Ula78GPWAZR
         w8q7onlhVOcgYFrwiYkWlRsb1olEh0fB2ffr+Yckhdv2N5K8fmLEHtLWEU0/zW9ZCxsm
         w0gM4I6VYKYtW0SGKo3ID6l7MI4MUDtIcsQS2+P7zxvHFyk/GtMbN7AWGl3/YbrMtReD
         deE//SbXIUqRtxi/qu/A4cMMqAKIVbPeQyje2RxJRBUZDt33GNf+blG1OQL6gPXzKep8
         dNcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651217; x=1797256017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B1dDXSZGRztxfPq76k//iYLKro8ytaq5iRtR4ezq0Ug=;
        b=ln5UemyZ3ZA3pDS0a0pB17qKnQbDzhBYuhwluTM+2PIjAzCaVnjfnNMA58xJDSfLf2
         8MmVMfB7mTab7aZgABo5YRL287HXeWRRUupteDmZZhVMA8LIClY+TjKT3Fyd9qqzA8Ps
         bFmJQ+5SMyeL4ZDCtpGATkJsDSS3H7QTKIkM/hYWgLntdAiVj392dGnj5t4zqiZtid3u
         Kxk7wyavWdZ6nO6V3DhtBwkeCxtMdP/GjRFNyK6YFf0XemCGaqls3w9YkEL3tAH4rRT2
         iX8BuDiI0OA9EOpQB2grACt8MVU5vFAZiLHV0PjkrIyndtBkf62ueq+D28X+IdfPFiBM
         5quQ==
X-Gm-Message-State: AB4q+uEZzZ2EBgSHl2WUFQ2rjKxTECftRgSkTFfQuTMGGr9q+lEHns7W
	0exmk5w38IJfqRtrOGMhLfkj8+j2FGTHLiXyMr3j3V2+1hPyupJNNQ+PyAVhjpDC
X-Gm-Gg: AZFdTZd8Ro2QFjIH3uq1fEXHCQ/FHnb42P/O65i7l1RZEvImhh2G7r5admr7YfZTcWn
	+dA4DS84sbpyZvvEOuVD1WAbZuUHNj0cmOYCIFL8vqGOzX+kqEJQdGjUdPaXdKGl83uEZcfttET
	SptCvc5dDD3q4w5R8sQAnjgXGjcgwM4dQmu5A7E9RRzyBrXP5FK0JwvYVpuzXvVuO9Tzo/E+cRo
	HtxTvak16WYmxHL8UE2FeDP/7IhZ0K9Lbg7HUlYmb8favTSaqeM0qmisabVxD8Fyn+mu+JpnDIN
	ng3s6JtQCM9BLM8D6EW1Ja3ClP3SKGppJKtzFAk3tu0RSyOweUWX7o8HEX6AfUOpGvQy7yNIQ7+
	y68a7Q344wPiTLuNe4IFaWBXb+rKQPUa0sCIwdjQvJnE4q5eUlsucqF2BwfXPWzTRRb4z1Z1gBT
	fQJhhkgc6Z98RQ9xcflqdqtroAbPLFlvsRSWiCpcqwAzYPp48jabYYlX9dmeFo7J78TFaS16GPm
	E3Yz9S6hRfj2CN4jkD1hWPnoIrXL5P5CBsHoxMB020OuO4eTG76nBDTi+Sr0gc70hlGbV8jiSeJ
	p8tPiPWHshmr7r5uo9Ti2WHE8rdEM/ZQFg==
X-Received: by 2002:a05:6000:4b1e:b0:492:dddc:64df with SMTP id ffacd0b85a97d-4d1e8cc3643mr20024883f8f.16.1796651216971;
        Mon, 07 Dec 2026 05:46:56 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm30503998f8f.9.2026.12.07.05.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:46:56 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] checkpatch: force the C locale when calling git
Date: Mon,  7 Dec 2026 16:46:48 +0300
Message-ID: <20261207134648.2130956-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_054700_540608_46DF2F55 
X-CRM114-Status: GOOD (  11.86  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  checkpatch resolves the commit ids mentioned in the changelog
    through git_commit_info(). To get English messages out of git it overrides
    LANGUAGE, but that does not change LC_ALL: with a locale that i [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42d listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.40 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.97%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42d:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 355B22020B9
X-Rspamd-Server: mx1
X-Stat-Signature: c7ohcgmoac9jigafaay7yjpeiudtnud7

checkpatch resolves the commit ids mentioned in the changelog through
git_commit_info(). To get English messages out of git it overrides
LANGUAGE, but that does not change LC_ALL: with a locale that is installed
in the language list but missing from the locale archive, git prints

    warning: setlocale: LC_ALL: cannot change locale (xx_XX.UTF-8)

to stderr, the warning is merged into the captured output and becomes the
first line of git_commit_info()'s result. The unknown-revision check then
never matches, so the bogus string is taken as commit subject and a valid
changelog reference is reported as

    ERROR: Please use git commit description style 'commit <12+ chars of
    sha1> ("<title line>")'

Force LC_ALL=C next to LANGUAGE so the child process cannot fall back to
an unavailable locale.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 scripts/checkpatch.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 5d20e5e317..6d298abc3f 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -75,7 +75,9 @@ my $typedefsfile;
 my $color = "auto";
 my $allow_c99_comments = 1; # Can be overridden by --ignore C99_COMMENT_TOLERANCE
 # git output parsing needs US English output, so first set backtick child process LANGUAGE
-my $git_command ='export LANGUAGE=en_US.UTF-8; git';
+# and force the C locale: with a locale that is not installed git warns on stderr and
+# the warning ends up in the captured output, breaking the commit id lookup
+my $git_command ='export LANGUAGE=en_US.UTF-8 LC_ALL=C; git';
 my $tabsize = 8;
 my ${CONFIG_} = "CONFIG_";
 


