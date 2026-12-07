Delivery-date: Mon, 07 Dec 2026 09:30:51 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaU7X-007EdP-2r
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 09:30:51 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5D3CB201774
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 09:30:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=pw7IYKpc;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ltNP1LBD;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796632251;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=j22d/v30actnnvrXVtSI7GVOks/hSql0Dfnix96KYbo=;
	b=L7tPw7aQ9PdhR3aaMrJXDWwsynW0geDmJXHk1wPc0km1BwBWXaxoVNJ4sjajo7kg/Yh7ec
	LxnZjg55euOtCk8T+65BrA+ERWLYv2y7zffOP81yWWG26bVsXtfPxvJ6SnNh7jukPaeXAf
	UX4jzCMwiTBQCE6fdIVEtOw9c2PXpfszdddOtB+bJ0fv77OQXNZoVwO+WXiLBTcO7iq7Us
	zMataw1WrreHeXJCgwgWDpuKzAN6liQ0JC1KjNd3WErmqmxcKu+hyY7Mnpe98p2dTTBDgZ
	AbyhRI1/nNA5IbnER4pO1dCUhdBpncsNLeUTchWKTS4PapaknEaCPJ6jlnyxMw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796632251; a=rsa-sha256;
	cv=none;
	b=dNdZEMJUvQcTwwyrpCtEYg8cMT5J3o6bSWU2e1Owd9hXArcj5W3Dg3F7sSYGnEvbH9fw0E
	4byljcAu0a5dbi3fQ8pELoZFzEk2ptE0Jsl11v1SuNHjJ4ih0G3M8d9N3IQ2NLm7/fN3S/
	V6mf13M2hkiD0+gOjxWAfTatA3Us5IZ0FEAaqTMGYSDxYn0T8xs4ttyxqRN8PcrAXaDVWB
	1YJSOmayyZhOZAOOF4HdwzemnnYbyyhoIEfutBbpK5xsXbRQk2XnQiaKqw5iW0i0Qi2FMg
	PTixvqpEycKAYE4h5JXnvc3rGXQEYbvuiZHwFJbbwzdg7YytFOKzxM1o83tB5A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=pw7IYKpc;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ltNP1LBD;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j22d/v30actnnvrXVtSI7GVOks/hSql0Dfnix96KYbo=; b=pw7IYKpc7HsrpN0FRGH/RqvJYk
	ozO2BXb92DROlpd8eJ/2cOrIm+MyMQmSdfA37J+kkVQQ8Susa87bK4P7dABjxNXBuU4pjDAnYpUad
	VDzUNejCg1rgg6fjKb+W6RqvsmGl2ZHGHY/10I0pqu5zkkMCmYoFDEueqW9+Q9DeWKSgqfBq9ixtl
	7KtC46vhIRYEUKKcJpPx0Au1iA6nhMHTTdI45+TwbToqLYx106Tb77VaDi+iRnniNtY78CluZhoH2
	2gixvtsWnK1rBVPsUTiPEQfFNStw40RLwm7dVDpN6ubo4edkTuS+d61k9TNEqGYsrYx6SIUr0Nt+C
	6HqjJdPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6X-00000004vPW-3b8V;
	Mon, 07 Dec 2026 08:29:49 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6U-00000004vNb-1aVz
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:29:48 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso25616895e9.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632184; x=1797236984; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j22d/v30actnnvrXVtSI7GVOks/hSql0Dfnix96KYbo=;
        b=ltNP1LBDVXeKuoSN1NjMjUkkMju91GsPZrB5aRC79R8BVE5ww8eNhMNb8pKSQ87lHD
         3l1UbzgcRuEApVie8v6djQyvilU1dIKzQGyxWuIWZRZO7qUB4tyKZ/GBjuoXn1X3M7be
         ocLbyYhWjLiKHcEZM48927Ltql2UfENyJjI20SEJfRSdvExXaqsh0EL21QWvnEX9CZRY
         RuA0EbbPuM2t5HTWhwKrR33mEtmWzVfLBrvs0tGF+cENUy/SdJIprKkAY+2Oz06XB+4X
         dpH+vF6BIeo4Nt9W6jAu9xSv9IYCFvNO8R98vthYywwLICuw1y6kbbKTIBipL6sW+Fkd
         yVVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632184; x=1797236984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j22d/v30actnnvrXVtSI7GVOks/hSql0Dfnix96KYbo=;
        b=EC+88WHxMrIb+MHG5B6zX0EAAUTfy8zLoj/OVWnjtHvB0HWNSy2L2lu7INNH0s1JAw
         gwl32PHrILP1aTwQ8h5g6PWjaqzZFutGEeYzoJ2ElU20UFkGoJw6yld7+0dWiC/g6u8Y
         Ypf+9CPZonF8e9YUOOm9PuywIY+cl3NiH4VFd8MsO5KHOfU+strJnaLflt+G6TwDNZbi
         tRY6LawTPYoLBCk/0jY4GlVjXr5lSAMtFvZJbT1NjRIuhXGYx1Nwp3NAChaJINHeYZRC
         hywbEEhpHFGzAlglDiBNXwfHoA3ek1nrGbM7wDiOOc9r5IQGM7jl1lEqbP3mi7Annqkx
         eu8A==
X-Gm-Message-State: APuU4Z+9Y0FcnOsV0EwngcaBPCn3MUxF0Y2bWIbgFDImZ/dRCTvgyzYq
	CMnCQN5fiIRxpD9KiQeiMGoWllRUQC/N1/RPa1IO+O1eC4rLgJ8CVpXuSd3l9zakbYU=
X-Gm-Gg: AZFdTZcumodxZQH8XKP/3Qxc8gZM2tF/C9Ocmfr6AMv7fiB9Ytx5brLgSeUz39XqHE5
	ti4ZSWzolfT8yCugDJcHbALOOS3FVa7cWfJsIgg+3nvzLRT4MHfOtNECmvvJS6vicERPsBnX/FX
	ac4WRWhisDnShUT/MKvlGZCGDa7wo0ql6O0TaN0GXfsOFGiaJ+VIs5PrIB+lSfGRU3VTjAgU19E
	ttCk8Y3wvXU1YMdCXxsdeoHsyz5opBkb/y4jFWemK6tfrNcUnM8PHugN1CG+U+oTdg4YgLLQcTE
	EhwURyABO+s8cQf1UmqhdQMNpo5czOHsVE5MYioZ+gBObY79kHEQ1H4OCS1gFDAKw3gGHdX7q/4
	IOTresQ8wrl3hTZInRZSVUNTMHl928xLoerfNHr1/9aVOiD6r5hB2QoylkMLSbRCiHJVOsNipZX
	hT59Q2KdP6yR06PoU4c/C3Dxdpc0w61ErctvjDQoJiUwtyedKfrPHoIlwFDSNpGCh4v14WqJOre
	XturnAUjhje5MHD5nrUbGFhUM2N5Rz7J4BJ0Ngp+8YJC76jFeXa3NfPEIfEkvoFW3i/LAlr3LfB
	uH/FtQD7K0mAAxMa131qcMLEJFYQAWtSej45T2E=
X-Received: by 2002:a05:600c:3114:b0:4bb:665f:7e52 with SMTP id 5b1f17b1804b1-4bbeb8bc05dmr212122125e9.10.1796632184424;
        Mon, 07 Dec 2026 00:29:44 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22180760f8f.15.2026.12.07.00.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:29:43 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 0/3] kbuild: fix compression of the default environment
Date: Mon,  7 Dec 2026 11:29:36 +0300
Message-ID: <20261207082939.451885-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_002946_434794_2FFCA7C2 
X-CRM114-Status: GOOD (  11.59  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Testing the fixes for the x86_64 randconfig breaks exposed
    that the default environment compression is broken in three independent ways
    on top of next 2cdf953929. All three predate the current cycle a [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:336 listed in]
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
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::336:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 5D3CB201774
X-Rspamd-Server: mx1
X-Stat-Signature: ow7ch1g7hb36mbwkw7jncypeisc3ntua

Testing the fixes for the x86_64 randconfig breaks exposed that the
default environment compression is broken in three independent ways on
top of next 2cdf953929. All three predate the current cycle and none of
them produces a warning, so the build looks fine while the selected
compression is silently not applied.

1/3 restores the pattern rules for compressed files that the v6.17 sync
    dropped. Every configuration with a default environment and a
    compression type currently fails with "No rule to make target
    defaultenv/barebox_default_env.gz".
2/3 fixes a typo in the bzip2 suffix test. The symbol has been
    CONFIG_DEFAULT_COMPRESSION_BZIP2 since 2014, so the .bz2 suffix was
    unreachable and a bzip2 environment was generated uncompressed.
3/3 adds the missing .xz suffix and rule, so selecting xz compresses the
    default environment instead of ignoring the option.

The three are kept separate so the typo fix can be backported on its own
and because each fixes a distinct defect. 1/3 and 2/3 are independent of
each other; 3/3 needs 1/3 for the %.xz rule to be usable.

Tested with ARCH=x86_64, each compression type in its own output
directory: after 1/3 and 2/3, defaultenv/ builds for gzip, bzip2, lzo and
lz4, and each artifact is a real stream of that format ending with the
trailing u32 size of 28 that defaultenv/defaultenv.c expects. After 3/3,
DEFAULT_COMPRESSION_XZ=y produces defaultenv/barebox_default_env.xz
starting with the xz magic and the same trailing size, and a full build
returns 0.

Alexander Shiyan (3):
  kbuild: restore pattern rules for compressed files
  kbuild: fix CONFIG_DEFAULT_COMPRESSION_BZIP2 typo in Makefile.env
  kbuild: compress the default environment with xz

 scripts/Makefile.env |  3 ++-
 scripts/Makefile.lib | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

-- 
2.56.1



