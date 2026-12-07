Delivery-date: Mon, 07 Dec 2026 08:33:52 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaTEO-007Dlt-1L
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 08:33:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E0BE5202228
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 08:33:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ayb8Hoiw;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lonLCU1m;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796628832;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=W89b/HmSScnwFL60z6W14kvi6rRqxpbam+O4Ifmxf1E=;
	b=IDMPKKjaNDyb+J1qAhMO7mTYD1wCrz70WqZJq4FKMpxh8BHA7/1oZIziaD1m/FsCh8YF1f
	qIPq3bpjBq81JTjsx6n5Cj/zV1CnyNa3cpJJzNNAveuCwJzVToFh/PfypX9ibcB0VpyB5v
	WZ+znSq8W/1FsM901fH/JbHO/kr83lTjwFmDHNz68IYNqDx5uBMnshd5vTctjtybVvyQEn
	mfDlEcoKwtGKKl64hIK+ar5FHwypmZAu98iHeI2fuOVxw0Fcw21paX+BHTQuJDh76GbhOb
	uGY8zEG/HEeIPqwmlixfJNTsjYIpzrCueaUgnqQQ1vZ5KrQyM5iA/HnsCdvmLQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796628832; a=rsa-sha256;
	cv=none;
	b=KNxmCobn4J1q75pWJmuXI3cDOKzfnnJCEQFEQu36Teax854w7yVOX6Jj9prAH6pnuMJzjd
	JPjawfntpgqABqIJkiahh292FMmxKjBr7UeuFcwPlhTS3tR51NdNNIFREZ0bt2saaTi84G
	8jK9uVNBwYtxd1+FXIiE1rTpfoidd5nfr4lOr73cDivPnxR1g2Awlm61SsJKAbHPXkzfkf
	1juk01jwZLqe4SvMOEUXAFBkyWYMMqRXnQpjxboC0PLynsMPKa2SBj5yNYx14KuWfQ07Xn
	0CdgV4AcWsbTLDcOb992bA7c70XZqiyn0wzB8P60AhOYHYO9bjMauD1KVfTdrA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ayb8Hoiw;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lonLCU1m;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W89b/HmSScnwFL60z6W14kvi6rRqxpbam+O4Ifmxf1E=; b=ayb8HoiwNGA33gR0Hnnv2ff27u
	w6/NdyyJalbzMXe+o/I9uVvvyNiy+aVFfS+vUPasKmYCVkOfbwlaZSyOokL0pMKPRH59FfiNbOpea
	u4Ce0dihyihw0rbLXuqCUwNBNvAtZum7cJM2XDzKoFaDaTY+8JwDIzJnSqOCkJq95Nb0xOf13uxT9
	0y5GM073DhiWEWIZSxbjFkhBwP4MxjXqn8xNlCFfuGBfA3UfjSjzMU4zh+/i4n0oBZFTDidaxzgzx
	4xdJINfuYYrFCAxpCONxv1SQgaTNTKBt46VcyO3I/EpBiBaSO16xpsVrgcLfq7IVZvRx7OHy22nWu
	S1yBJDLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDD-00000004oLQ-2Q1y;
	Mon, 07 Dec 2026 07:32:39 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDA-00000004oJy-47dS
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 07:32:38 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso34454845e9.1
        for <barebox@lists.infradead.org>; Sun, 06 Dec 2026 23:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628755; x=1797233555; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W89b/HmSScnwFL60z6W14kvi6rRqxpbam+O4Ifmxf1E=;
        b=lonLCU1mT50ROIo6wTSPOZ0isRSkV7ng4ubm0BMBrT/RtZzItUgjarmO4eqflWQErq
         nDZB+cXIcQAeRLlx7Pjh9j/lH2d43g0Mp2LY8g0kNvnMcVFnFMircX6kGVJEKj5AroGl
         YI+QJUPLcvtRsYjmukT3gUf4B9FzEcl9RSS7yimj5CiE8prDhVJIeYALMGdZIg9O5Dt4
         Z82g+CER4/aUNi9jNh9xp1minDFr4Mvlwwp9oPjuLgzE253b4pAtHTd5zFW/KOZLqd2B
         5r4QUjOLtxyuhxzPHtuN4NYXQEFNo4rrsZmFqLdlNrqPOE3hmDP2Zm+/AWuCSyOp/zjh
         od9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628755; x=1797233555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W89b/HmSScnwFL60z6W14kvi6rRqxpbam+O4Ifmxf1E=;
        b=Ou4nOo5Qb8LnjDCYsLpvLqSgvPBrOwVDTaY87azd2z5m1y8vGMPEmJzTuH+XJ8dqI6
         kUCaNIkgtZm9j0SNQMILfmHniQ+026QbLVwkbd7EsghLDg41niVQduOlY8kysZi2I+ar
         sI5LFHaFNIs9DYKyGRZrBtGrq84v+DG/HSD+Pv4P5XH9PBCy6VUMrSgWfsbHqZjcJ14f
         I3BVGyodGVljVJtD2zofj7pidbeZwCC4FRGBJvMdKKzDnWnAUur1WmbJFXmZmh7A3/dc
         984Q0uS5+qxRSMJt9V8u0SxaQ8BpkKMFm6NFBrRvCVn6RcyS90MN3bm8PIV09MVqnrbX
         ZC8w==
X-Gm-Message-State: APuU4Z80bff2I5DPHypzF4KapJPhroTC1MIkcNODlUUQrap8NQaxDpNz
	sY7OikyQzbGKA5C0ecQRrXsGc4skxZFAw01JTEvp9HmNJHQwHHvZdAYbQHsCO1ms1dc=
X-Gm-Gg: AZFdTZdY4EOmN4cWfs2FCM/3eCNy2PUIwZEJUoOkB2yIn+3Oak1uELwCuux1VQXVyzP
	QZHShPEqEOtqu1JiqOjjAGnYFykY4z116QRESdRZSAiLNZBAi4EMAJMQnsbv/KiKo4GqLEEzUrH
	xWGv/TGIVGOaY5sXfzQzMEXPruhmsaqO0jutq69OUiwaQ9hkuBLqzZ/capY3J30d7bl5nv/vrDy
	TWhTg4HK+dmmFUjn5mHingZlfc2YrQfIwUQJapKoFx/+zkr8/f3Pb/m9RGPxcD3pK9CU0eeDz4J
	XoOFa/pDdULHR6OLeuuFK1u6a4QFuXtFchHxRFn1PSk0zKcYSh8RDseVjjVdmSMNJIgN48ExCSg
	i4d2IbowEyKNjzsjwYXxTK7VQuDLW58IHK0/8ESjhQm0VkKoX3Q3tdMIoYmWQ8m+a/qWdvmXNx5
	BdC93GKriG6kKvtd9qU/P49aA50mUFnutsDjtnd4XyeZwOmOLYXEUjNa1paHM9x/UWOuyfnqbAN
	cIlUXSC4VX4zSplTFOnyuUZN/SBI9V1DMCHfSZpp0MZAJkvTmOIOIF198yU/7ecBDE8pGRLqxgD
	3S6maV972X9ooyNg9KAT7wp3eg/amF4hqK+4wRA=
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr198933905e9.32.1796628754660;
        Sun, 06 Dec 2026 23:32:34 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm402947835e9.14.2026.12.06.23.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:32:33 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 0/3] commands: don't print NULL globalvars
Date: Mon,  7 Dec 2026 10:32:25 +0300
Message-ID: <20261207073228.262515-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_233237_024884_48A2C597 
X-CRM114-Status: UNSURE (   5.26  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  print_header() formats the login line from the global user
    and hostname variables, and barebox-update passes the same two to xasprintf().
    Both may be NULL, which gcc 16 rejects under CONFIG_WERROR. Fa [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32b listed in]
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
X-Spamd-Result: default: False [-11.29 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.88)[99.47%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32b:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: E0BE5202228
X-Rspamd-Server: mx1
X-Stat-Signature: saoqh9rkyxtfdggqx5fc1z7pbtprmwmc

print_header() formats the login line from the global user and hostname
variables, and barebox-update passes the same two to xasprintf(). Both
may be NULL, which gcc 16 rejects under CONFIG_WERROR. Fall back to an
empty string, the same way common/devboot.c already does.


Alexander Shiyan (3):
  commands: bfetch: don't print a NULL model
  commands: bfetch: don't print a NULL user or hostname
  commands: barebox-update: don't pass NULL to xasprintf()

 commands/barebox-update.c | 12 ++++++++++--
 commands/bfetch.c         |  7 +++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

-- 
2.54.0



