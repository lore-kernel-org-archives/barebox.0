Delivery-date: Mon, 07 Dec 2026 09:30:51 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaU7X-007EdE-1g
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 09:30:51 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id EFD60201F7C
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 09:30:50 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=CMzbqUCm;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aCxBrTyI;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796632251;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=kkUhMxJi3y1DQsCsZgVZJPIxB8QVATPjkdKfKyiCfKQ=;
	b=SjsuadUSMK4T7e8iDkbpSyn8MJocm0VWsLEca3WnC4zE0fKLE6O/Or74Faa/aXe1YckNM2
	5UKn5hy2M/mXnvJE0DVaqls470EZcwALBAcqx8rgSm7C3hyVpnVVXKmnr5QRaZisx9z7m9
	MrfOiSDvOv8AS7zrXcy61CgHS1x3oMQ72etCZm50zx9zY6kfWiaIdMMkskhdj7rVV7G6O5
	A/XVzd9r48m+AGBfJ8g7jspSJdRvDLa3cfRsKtRnzDjB+LBlkZP+HfIryhRAPtkPtSRVD/
	WqSF0xPDwNDUoewqVsiDW1qV0dNUBxbF4PbLTGTtXAoFc87U5yZrShLXFg9fUg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796632251; a=rsa-sha256;
	cv=none;
	b=CKaT88Kj5Xml8Q8fSSCDpTTmhYEvPR/qIx9llux29N46cVRro57uBAZMZkWPMnERWVT2ju
	zw6IlRn5u8XVcj/EsS+PaXdLC/I3wmuz1tequOZc6peQKm3BeCC16H1/P0qPDQw8UwKEb+
	MlvhxDcYw1qAXYdN0mYnxNPafrXr0r032Kko+luAkyovPOqpTmqWZWIUN9XSNS2hKaO1ZW
	MxUEqaDnDpE973DWM7ejgF/mIokHPPv8BjwdBXS2j4nxYeSf4QROMVQ/4UMgWcrFDcPJ6L
	9kM2+/yHD6BZsRrfPErJ4Aj82f7/ODgEMJJ1n7+1ixM8vIlTHohPolpW3XS7PQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=CMzbqUCm;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aCxBrTyI;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kkUhMxJi3y1DQsCsZgVZJPIxB8QVATPjkdKfKyiCfKQ=; b=CMzbqUCmhNfOHK
	2KWDsKK0KyQtrWuHJu/ALCDsK1d2Age0qLaFIYMnQ4NTezDi+JM7WXlmCCLe/DEFhXmIA0gG1o6+F
	ROPQbMQZc0tKTZ0+Lg0bJIG6gS5wLNxJ5FWzuoYIba8hM/SVC8oVqXf7LKHzcgJr0Z976MoL8CV46
	RrG0+YsitnJjXdo66Nh+1n6BkQaTVzfcyO/7tB/8G0mXNbIBBFojW3fEQBS1OfYE0joKFMmtDXZ0W
	3RO5B03R+jjYcVUEbijmbQjDDNFl1CCdRzAn0UTmV7tKU4dFIEAoe00lv/CyANkAK1/H54/QW6isT
	jS08fm9pWk3lZPhlmI2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6X-00000004vPd-3wPO;
	Mon, 07 Dec 2026 08:29:49 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6V-00000004vO3-3Fdc
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:29:48 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1776582f8f.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632186; x=1797236986; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkUhMxJi3y1DQsCsZgVZJPIxB8QVATPjkdKfKyiCfKQ=;
        b=aCxBrTyIjjIuJ2RxTOEz11u2NcG6RvT387tF0p7Q2K/ln1R01bWB1NEeibtAZVJH//
         /aUOuqPZjX7d7ZfIoHVXAwgHWnwbrlCy24Tu4k6B2V24sLkegsbh2dYixuTK216Yt9tn
         km6GJz/jiEt8TlygS8Svz5zcgnndDPf74pO1mTfVlDevt/M0zg0kS/sqnDro8l5ZpMGZ
         x0iUbsm0uL+4G4mEiqT7FjJM9a/ONlQqQkErmxuDCC1arN77Cy9vX6cM2j2eE/gHbqF2
         +fr5LEEcwSrUNk8tQ7PXpDmJAqF6s9SlEO8v67GKxZnZTe/y2xMS0ZpH+0fIjRtPrMG4
         PpkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632186; x=1797236986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkUhMxJi3y1DQsCsZgVZJPIxB8QVATPjkdKfKyiCfKQ=;
        b=fqJlBZQZjth6wXFGWDRuXc6ozn0Q1giQk5V40tut0WTb18apNWDNBo87XhPpqpUY82
         yovQB2vqtM7OuziQF3o3/MxXgvCtsci3zlyjdxt8p/79FabLlBY2qNpB91gq9ZXoalaK
         SmPIzMmHgU816UddPsHgUQ2tzAbEaidJ5N1cihvtbQH2uQO8VGfFuu7x0BIPIjMvRsg0
         nyAPKReDYuoMSZ68ptJIoXaG6lTqh/+/E31CEQ8Aeo1Xw5PNU4dnoW+Hs3lnf6qyOw4Z
         dIEg1ARJbzEl6EdpBwQZvqDvGZ3sjBPHkD8TegLobZtvYFOvAo1/gxS1v4lGkP2H9Td5
         pHiw==
X-Gm-Message-State: AB4q+uHx9K4Cf4BaYvcc/D2KL9USZ9tqnIlPrUq1DEwvtlcj6W66n7ec
	t3bqroQi/elgUUdqWxi1tQZ5aA23Y89KW7n7tYBKLdc5Hw2L1xaR1SNkndCNv5PYgfw=
X-Gm-Gg: AZFdTZfzJTEqYyLOEe3K1TIhL0qnvcI9sAbSf4C6XdCEIa8Kjdyg6hGfuyk+UB3q0GV
	JhInVevTYdAjrxmkgpPbE/w/9gy51Igi92bMDwbgfV5sxlFnjPVBOqm1bz07ej382jcyPMxo8OS
	2bSIl8q22Ir7dvDYiH/A4vqikfZHzNfYD7plzrXuWuAm9jd4Sc6B63CkEd6PZmKgkzoROUg5Szr
	0i+KYEQP08ar6zdDZSUxBKi49g93rjnLpSMe+X9urvEj3NDaWBuUsf4H0ZknKoqnsP/tDwbl0CM
	G8KY3bQ0AKEhsB8frXyqTmUENc4JV9jvUIEW/pO7MgPU+yATe14kKh2rDtflek8FuzMGTRyGsMg
	8ato+0bwMv8gICLlYonTbQLdnZEIdkJV+T3McZy+hj9gO/J4NYXz+oukGz0DRk+miYaiS94WyRO
	dT09O+om7lHbbjfuS8QRnFUFtEs/eARs+HUvet5YqMMj6ZZAALMsh5Xs66jHNBAYqNLClFWr1WY
	nhlQvrEY8r9J1LWDZKIkq+z9vxsbz+GPGPU486Ef+avnjw9fJ3DW3QMfNTPEvV3yh0gfGd/68a5
	hIxCjSaAVcfTw6FVSJeuGaj2mTXRVQekSv+QWZs=
X-Received: by 2002:a5d:5502:0:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4d1ebc9fe2cmr16301702f8f.40.1796632185605;
        Mon, 07 Dec 2026 00:29:45 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22180760f8f.15.2026.12.07.00.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:29:44 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/3] kbuild: restore pattern rules for compressed files
Date: Mon,  7 Dec 2026 11:29:37 +0300
Message-ID: <20261207082939.451885-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207082939.451885-1-eagle.alexander923@gmail.com>
References: <20261207082939.451885-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_002947_831291_618A02FA 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  commit 48d0d0cc28ed ("kbuild: sync with Linux v6.17") replaced
    the barebox-specific wildcard rules for compressed files with Linux-style
    command definitions, but did not carry over the pattern rules. [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:433 listed in]
                             [list.dnswl.org]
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::433:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: EFD60201F7C
X-Rspamd-Server: mx1
X-Stat-Signature: 5jc33w1tw5fyjd794jcuijs8rajfhgtb

commit 48d0d0cc28ed ("kbuild: sync with Linux v6.17") replaced the
barebox-specific wildcard rules for compressed files with Linux-style
command definitions, but did not carry over the pattern rules. The rules
are the only way the build system knows how to turn
defaultenv/barebox_default_env into barebox_default_env.gz, which
defaultenv/Makefile lists in extra-y whenever CONFIG_DEFAULT_COMPRESSION_*
selects a compression.

The result is a hard build failure for every configuration that enables
the default environment and a compression type, e.g.

  make[1]: *** No rule to make target 'defaultenv/barebox_default_env.gz',
          needed by 'defaultenv/'.  Stop.

Restore the rules, using the *_with_size variants for bzip2/lzo/lz4 as
those formats carry no length header, so the default environment loader
in defaultenv/defaultenv.c can read the trailing uncompressed size.

The new if_changed implementation additionally requires a FORCE
prerequisite, so add it.

Tested on x86_64 with the four corresponding decompressors enabled:
gzip, bzip2, lzo and lz4 each build defaultenv/barebox_default_env.<ext>
as a real stream, and every artifact ends with 0x1c as the trailing u32,
i.e. 28, the size of the uncompressed environment.

Fixes: 48d0d0cc28ed ("kbuild: sync with Linux v6.17")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 scripts/Makefile.lib | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/scripts/Makefile.lib b/scripts/Makefile.lib
index 384de38629..d4cd90b274 100644
--- a/scripts/Makefile.lib
+++ b/scripts/Makefile.lib
@@ -267,6 +267,9 @@ quiet_cmd_sha256sum ?= SHA     $@
 quiet_cmd_gzip = GZIP    $@
       cmd_gzip = cat $(real-prereqs) | $(KGZIP) -n -f -9 > $@
 
+%.gz: % FORCE
+	$(call if_changed,gzip)
+
 # Bzip2
 # ---------------------------------------------------------------------------
 
@@ -296,6 +299,9 @@ quiet_cmd_bzip2 = BZIP2   $@
 quiet_cmd_bzip2_with_size = BZIP2   $@
       cmd_bzip2_with_size = { cat $(real-prereqs) | $(KBZIP2) -9; $(size_append); } > $@
 
+%.bz2: % FORCE
+	$(call if_changed,bzip2_with_size)
+
 # Lzma
 # ---------------------------------------------------------------------------
 
@@ -311,6 +317,9 @@ quiet_cmd_lzo = LZO     $@
 quiet_cmd_lzo_with_size = LZO     $@
       cmd_lzo_with_size = { cat $(real-prereqs) | $(KLZOP) -9; $(size_append); } > $@
 
+%.lzo: % FORCE
+	$(call if_changed,lzo_with_size)
+
 quiet_cmd_lz4 = LZ4     $@
       cmd_lz4 = cat $(real-prereqs) | $(LZ4) -l -9 - - > $@
 
@@ -318,6 +327,9 @@ quiet_cmd_lz4_with_size = LZ4     $@
       cmd_lz4_with_size = { cat $(real-prereqs) | $(LZ4) -l -9 - -; \
                   $(size_append); } > $@
 
+%.lz4: % FORCE
+	$(call if_changed,lz4_with_size)
+
 # Flat Image Tree (FIT)
 # This allows for packaging of a kernel and all devicetrees files, using
 # compression.
-- 
2.56.1



