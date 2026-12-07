Delivery-date: Mon, 07 Dec 2026 09:49:34 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaUPd-007Et7-33
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 09:49:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 9DB00201898
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 09:49:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="gH57/1St";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kBiE5RUv;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796633372;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=udaEigbqHZvM9rVVf4ez4E+e/W/kXxy/qgRtTlfobR4=;
	b=AgeJvYWRfOsvyRmFKLQ/BzLi/ATqP4FI1x5MSrf1u8oWrZH3HhgkV9nneeZUda8ewh9Fa+
	bT3btuTm29j4VSGDT6ot49l953UFBeX14nnrWZ4aPgZSvfprPYcxTTru2UHVDklFozFMxL
	O0GDrOdPXbSBg/SoPaBUIyy839rI6F9K2UH2c4ND9UlTf/oPCJ4U8JTc5R0s4go+R+HTe/
	44sKq/3IvpBhU/bWXR82icxNQHUIg3WJd+O+NkKaFXujEm1Ei3LeaygTlB6c5/2/wEhxgj
	cixmw1dRzgzyzliMf7YuuN78rd/PQr9SAhdBZS2/6jxJMpr9wXwf0atPje5p7Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796633372; a=rsa-sha256;
	cv=none;
	b=e7nFm2LSlI8DXwi5dMxcmkNJTmdtvssY5+SuaZ42xfJ6fBztKDpJQf4Y8h2JwAmbIIApHl
	OUmI6ttfXkoTsHajDLB8p4EAs9vxtATaPWeI14pKFqv44rau5jYNF2wFaeZdYR1Wtki0+3
	2PsCIzcpDr+T0l2jMTR+tG+AyScqxQ3Sfff4gqxoE7iIzvCd2Mmx15VYGaUhudNYVMQauq
	6fsg+9w0waaGmd/TNtdcegpnpzqhWx0fnDpBKAkVupspWKXrFn5y2F64SpbhITQQOHPlc6
	6DyFBtrTCase/5yvqC2q8ra1RtDwwAX/4XDCF/6EA74+UW7sFZSzdTzUvlBP6A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="gH57/1St";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kBiE5RUv;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=udaEigbqHZvM9rVVf4ez4E+e/W/kXxy/qgRtTlfobR4=; b=gH57/1St2hYr15
	S5SMr0MM+0mLPD2/1UElHj/+EQ98VkUDMjUY9eqUW+99Unmx/41YRKt5CeblVKAd8qZz/9ZflygYg
	wCygHI16zHv3d8X2hf/IC3j1u/7riIUSIvnMXDoDP9lWOOBCjOW6lU2T2DkujYjSIW4EPtdFDiGF9
	01D3QFKH3F3By2xSoEw6jhK7oHJ1WT2dJF4Onayl8jnLZ0FzarWZ4sV5lmX/rI1jh9cLh4SZ5UOwS
	Y0QcIZmjz8jWPM1HH9Zmsli/LYxuB+rWxQBite1cleLszqhvLKPYwXFIpKMt9YN55BZ5kajjzsWGn
	KnYrUYLN1WXDAqwnpmUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6b-00000004vRB-0wia;
	Mon, 07 Dec 2026 08:29:53 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6Y-00000004vOp-0td9
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:29:51 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-48dee593f18so3248479f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632188; x=1797236988; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udaEigbqHZvM9rVVf4ez4E+e/W/kXxy/qgRtTlfobR4=;
        b=kBiE5RUvCUwfD9DrN1SRF0KNon3qb+c10tOTN85GgNPfUekNU37FR1sEN2/3hsB4PF
         P3TDM+KqIpH9aU8/R4GQuK4S8NMnSsg6tXhDBJHMILfmV/tjfeCRkbUbcXyD+OFyXiRg
         Kdf6tVHVFDYh8UH5jV1iHun07RCPZSWqiaaodJTokoIh3MkhDd5vaar7mKTHMIULlXYY
         jqmfGc7b2rgQCkSDTJaZD3q7d/p0CyEDnireJ2dPCDN1j8ft29qG19VzBWu6o9Hq+dI9
         MsWu7oa4Fc/XrnPNtrrd2GwjA08CKZ95gVRDwG5k7tG72o6L1QMKL/WzQdTjHATb7DPq
         ijog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632188; x=1797236988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=udaEigbqHZvM9rVVf4ez4E+e/W/kXxy/qgRtTlfobR4=;
        b=qNgVHCC2VgNTBtPdDdxZzsGihn04VLkqEiR6j2yBF0fndmu2FL+hcOce3VHCW1t3r4
         j8bJcs+6Zho/C7NBNTCAFPgT0HljqvDeoA4jsDzi1J8KqutlWns4CYNOoOin2pz1fUVC
         I4x0qho29827NRurK81Kw0ISJprVMzPvQk42uLNSFb93us8MSSjV0b+5qtUvI1KbAjCp
         A8/JZpsiAIn3J6EkE6spt5cwYYZuMw4HLOaNm44fIPMlR/OSbhwhR5AGVSzXfY70c+2M
         RbC/VW46Kb3Mxs3p4OPpvB5higqi0uoV4XOpDp8JFL9j+M14V6GyRAWhFdjWWBhvOGyX
         nQSA==
X-Gm-Message-State: AB4q+uHCz2kXxvlGcCmafy9lF9cxZwUw7IizY3GXI2gGz7vsVGR44deZ
	5dIp9BaYIzu+0H810m59tTfCTY6NEmD/oftLDbEYu0ofEbPe1C97fvKj1JO/gKFFWNw=
X-Gm-Gg: AZFdTZcrHRvIYo0MZYhDGp4cUk7DEqm/kr+DeWrNxlYIpneHKsnIfUHRKZmRQDR5OcU
	/ZEgxKgIWwOFm/C3UawbqJym+COD2a+w66icJyMCDjUAOVEBWCf0sev7LkzbfOEKqicoXtLZPFd
	Z+XMQ7dIcvWn/fGT2DNzpnbALeZWjNnIoh+Htx/EmTcPePdnWbQ9eRoqBPoI0Cl56PNv79PtnAN
	Nj1QeELopz0FrLe+UZISo/aCBvzBxfOfsokIK0FDT3BdBpZ+bhQd1NeWwTH4CtQAampmkEKIQLb
	0vmCbCt7NkTjFXDny4m/xW8+AK7r16P9VHNkNv+O2w6jAKe45AuNKnyhg9dEq2ESMP0DYcYk+E9
	xSMWgGApwgaMk2ZF2zA0XvKlOa25vTtSLbx+jCjcN3EF810TUnUSCZooDxSrFqt3akKpWfLIl8h
	50f+W6pbyosV7MmbN09lAvkJWB+AoUZqCUyl/bLeZYNXRT2Eyf7sF8Ci9ueGw7TBwHOealIfA2R
	PQK+gSlADYjVV9ZM+XT9l3z+HdCtnVHNX4R8cji5epr3lZa0L7eTOmQHJgM2dSwe8gHeACLiE4x
	X+neh7Bi7/+BA/KQ3x/DInaS/JYsw5NwyDWFlws=
X-Received: by 2002:a5d:5f46:0:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4d1ec0764bbmr19412735f8f.42.1796632188191;
        Mon, 07 Dec 2026 00:29:48 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22180760f8f.15.2026.12.07.00.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:29:47 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/3] kbuild: compress the default environment with xz
Date: Mon,  7 Dec 2026 11:29:39 +0300
Message-ID: <20261207082939.451885-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207082939.451885-1-eagle.alexander923@gmail.com>
References: <20261207082939.451885-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_002950_282765_DCE855E7 
X-CRM114-Status: GOOD (  12.18  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  CONFIG_DEFAULT_COMPRESSION_XZ is selectable and is even the
    default when XZ_DECOMPRESS is enabled, but scripts/Makefile.env only maps
    gzip, bzip2, lzo and lz4 to a bbenv suffix. With xz selected, bben [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:42b listed in]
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
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42b:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 9DB00201898
X-Rspamd-Server: mx1
X-Stat-Signature: mkirjuswzqta6wjaaxk75bppib1zr8us

CONFIG_DEFAULT_COMPRESSION_XZ is selectable and is even the default when
XZ_DECOMPRESS is enabled, but scripts/Makefile.env only maps gzip,
bzip2, lzo and lz4 to a bbenv suffix. With xz selected, bbenv-suffix-y
stays empty, so no compression suffix is appended to the target names and
the default environment is generated uncompressed while
CONFIG_DEFAULT_COMPRESSION_NONE is off. Nothing warns about it, so the
build looks fine and the setting is silently ignored.

Add the .xz suffix and a %.xz pattern rule. The rule uses a new
xzmisc_with_size command, because defaultenv_load_one() unconditionally
reads the uncompressed size as a u32 from the last four bytes of any
non-envfs image, so a plain .xz stream without the appended length cannot
be loaded. The appended bytes after the xz stream are harmless for the
decoder: 84 of 88 bytes decode to the expected 28 byte environment.

This has been broken since the option was introduced, as the pre-sync
Makefile mapped the same four suffixes.

Tested on x86_64 with DEFAULT_COMPRESSION_XZ=y and
DEFAULT_COMPRESSION_NONE=n: defaultenv/barebox_default_env.xz is produced,
starts with the xz stream magic and carries 0x1c as the trailing size for
the 28 byte environment; make defaultenv/ and a full build both return 0.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 scripts/Makefile.env | 1 +
 scripts/Makefile.lib | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/scripts/Makefile.env b/scripts/Makefile.env
index dbddba9add..39ab4ee32c 100644
--- a/scripts/Makefile.env
+++ b/scripts/Makefile.env
@@ -4,6 +4,7 @@ bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_GZIP)	:= .gz
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_BZIP2)	:= .bz2
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_LZO)	:= .lzo
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_LZ4)	:= .lz4
+bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_XZ)	:= .xz
 bbenv-suffix-$(CONFIG_DEFAULT_COMPRESSION_NONE)	:=
 
 obj-y += $(patsubst %,%.bbenv$(bbenv-suffix-y).o,$(bbenv-y))
diff --git a/scripts/Makefile.lib b/scripts/Makefile.lib
index d4cd90b274..1b244d0250 100644
--- a/scripts/Makefile.lib
+++ b/scripts/Makefile.lib
@@ -377,6 +377,13 @@ quiet_cmd_xzkern_with_size = XZKERN  $@
 quiet_cmd_xzmisc = XZMISC  $@
       cmd_xzmisc = cat $(real-prereqs) | $(XZ) --check=crc32 --lzma2=dict=1MiB > $@
 
+quiet_cmd_xzmisc_with_size = XZMISC  $@
+      cmd_xzmisc_with_size = { cat $(real-prereqs) | $(XZ) --check=crc32 --lzma2=dict=1MiB; \
+		  $(size_append); } > $@
+
+%.xz: % FORCE
+	$(call if_changed,xzmisc_with_size)
+
 # ZSTD
 # ---------------------------------------------------------------------------
 # Appends the uncompressed size of the data using size_append. The .zst
-- 
2.56.1



