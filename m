Delivery-date: Thu, 10 Dec 2026 18:24:08 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhsG-000aso-1r
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:24:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id F284D201838
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:24:03 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3J5eJh0U;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nWOFOly+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796923444;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=4j51pbwJ3ruCqfzUnsVjJubtd7OZiUzfpSSS9C04SOw=;
	b=ISMUbFzSJZgpiQWDjN4PUeIhgufm3bh9RxhDftdTYYTc6LVrchWs3Q4ad6dFHkkl3N+l96
	6fFp7DgKY67F3EQO71ezdNJqonTrcOQuCijvUHNyK/Mutgy5o1sUHqlR54kYDar6Kp3+2v
	+JElri3dACsRGtmus+ZDHnKiYAIVZvIQT+JicpIUoQXjhAct+m6o1Lje40wJqcZLB3IkZe
	f7WFHJ5oevymm+LvdRUEWZ+aSHZQmRZA1AXCPKijSSZYNdnwLN68K3C14qttghAX3wYb4+
	PuBrYySMKiOvNMMlLaPZQ6xhmo2yASgjuqZDrQQioI1jx9B5Li8btqppKlVEEA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3J5eJh0U;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nWOFOly+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796923444; a=rsa-sha256;
	cv=none;
	b=HdfkPtO0enCNGen1ikw2n5xtO+Oid3vnOZFKssN1sDEi1MuRsDThS47mHvOiKGnZHkzlD5
	yuGimtotxLhUDnTTVca+cObDHbzSJuT5VPsu/fEMJ/0PJyB6YaD6mL890PEqeB2j2rqVCN
	fBFwLJ9loQm0IFJf1VidImpespRRjSsSXmvEvTJB9V7bR5yW8GWaunvrtCOg3LnGjddYsA
	JSOzbJdYaeOxFTcNVOcbi10f3AAlagMIKeC2W4H4GnDuLP4L/Cn+xvA9iPws4kVAszI8tc
	SVOhV7huslVfENlOwT++mY0gsug06Z/V4F9AGlTH5J0umi8QK6jxUGMBS1ozSw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4j51pbwJ3ruCqfzUnsVjJubtd7OZiUzfpSSS9C04SOw=; b=3J5eJh0UVrKSr1
	VSqPEb3exi8Sw5DsIXvlMSZv3CO6BwwPTMOkx1R4AEiif1kN3oGcLXRkO9ZjpyRmujWj33V9EtoAs
	5zZPGlcDTk4gLwWm1o111C+zQqR51UCHHi2UDyoVPgxIcZpN5tuDr7I7jWwSuG5JJrAO0m4A5b+wl
	g0zobiInz+6Dd65a6XMmIi0AHMZCnB415IaAuSLFuRSBjIqXzEau+UURVCThF0Nn56TaPAlz32FUl
	KkKpqYugY8NFdSAnZ1JTu7QkKG126yxLMzcjsSsTax71eqZJO9VqMZjHE0V6JbcwNmGl1AgUkOoq0
	NiJuSE9FpzWu6eF7e8Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgm-0000000G65v-3sw0;
	Thu, 10 Dec 2026 17:12:16 +0000
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgk-0000000G61R-1SpU
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:15 +0000
Received: by mail-lf1-x12d.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so667575e87.3
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922732; x=1797527532; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4j51pbwJ3ruCqfzUnsVjJubtd7OZiUzfpSSS9C04SOw=;
        b=nWOFOly+fYJ0TGoa6wDu7dPGeYlhA/t90F7SzfSO48HaVDwTqN8aqXCwbhlmBuE1eQ
         8ztR3O5WbOIpu6PSQY9u26wXz8sFpr0f8EAK95XiJM9wqFQ80Tm89mZGTqAua0vF+ODU
         i85EmO8Ws5Ry9yjZWf7mM1bWnI1Rq8bmcfW6/Sh3JQvE6CWjthLp2vRre+/oFQuLKOly
         ENV1mAV7S2BIFnf/kGgMsbV1QfAFFNOqr4WWmJctCVS4BHoqO0KC7R55ptGxk+lWCB5p
         TDaH6iUlseA/pGenMIv3EJMYkXjsRupf7U5czex/DLHZXoKcX+beXx/7fHNVbAc/2amX
         cwMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922732; x=1797527532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4j51pbwJ3ruCqfzUnsVjJubtd7OZiUzfpSSS9C04SOw=;
        b=XquyBTiNzp6baZSg1FUWjuwmukz6hlc4XSwBCYO5o9bo3AAPGAw1sLiWzOpLjDnXoX
         1YkDbIAgrLAiixuxClf8c+FvWOOzGdAB5ARadUhjWgXm5C8qubK1XlVo9zANzKiDY67R
         uFOpazx/UHKGcHdoUdj4ndGLKcMxbbDhwufsGbBCphE1v8a3yOwDti668K9z77O86hyE
         XRvyfdlRRcaFlWcAvmwAulkQ17ex4bOrhq2FgwDK5qY/g/Q2twRt7GKUkjH7RGG5xkU4
         YPEnJYGpzW0nwkw/vnFfDfsilPz+7pYnyid4vd78C5UxAVZri9nXTN8ZNUPnlhoU6C7F
         JvDg==
X-Gm-Message-State: AB4q+uE5Gq9mO0Q8bdyuvhINVqRWeDFNOsgs+oZXWuuEwxz0Ktxd0JuI
	anQmSfIaX9Gmy5lGFDjxmJdrdO3DnOcsHPtIeaj58pfnv8/naxBHRyXQntYkrG6t
X-Gm-Gg: AZFdTZeL/HB85lHprMvkIxAAEIfy2zb5PaiQUCRVbYxNbUY1Ini1puyVNg+H7/gkUu8
	DKoMbcvUtbRfeJITRbQp49BnyElpXYftscC6plxlUF8Pahr0ox9XTUv5IZpO9h0KnbQIxbTRqan
	jX2pqL2QbKLUWhfluGYuQBS6r1smXTDvTJp3DvSZIKt9527IMyaZ2Li72Uukzif+jztltVhJVE9
	GqYrrfZvvsdQ9MCA4zO2Uqp12szc4vBh+ubBzVyytsQF5g+t6NpvRO+K3vPYGE8F7VqajDIOkjF
	PTsGwrlnq/M4ZtFo5Mt4XOi8yeWZ70k/Q3h76VvjIKRdqXtMtZHR6EASvDkgbkgMfC9V2G3YN1N
	SxqLgxTppOx6PFbZMSUMD3Ep2IeFTXcjAWcMWQUml9VMuTHPN5YsZKRpCDQnwHsiGr1lI0dBqVx
	doBUuHyReKun2zDSgC3CmviKI4KL10Gt4VekFq7H77rOl7q4gf5unpAIptr+7WvXYZAqlv0iSJ9
	86oV13NMpSDSfF13TWDoDbZ5+tzv3QEFXKxfL/akQ/iSHChuyD+6biTPpM0V5LPN2CFnC4P54V6
	uZna5l3H0AA3GZzB84ZOyWsEMjmkrIbEYw==
X-Received: by 2002:a05:6512:6d3:b0:5c1:5c55:2d2d with SMTP id 2adb3069b0e04-5c3b4bb1e1fmr1883596e87.26.1796922731884;
        Thu, 10 Dec 2026 09:12:11 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:10 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 06/10] Documentation: remove the edb9xxx board pages
Date: Thu, 10 Dec 2026 20:11:53 +0300
Message-ID: <20261210171157.1073216-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091214_445964_F092B774 
X-CRM114-Status: GOOD (  11.64  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The EP93xx support and the boards built on it (Cirrus Logic
    EDB9301, EDB9302, EDB9302A, EDB9307, EDB9307A, EDB9312, EDB9315 and EDB9315A)
    were removed in commit 0900665e0193 ("ARM: remove ep93xx") in [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:12d listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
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
X-Rspamd-Queue-Id: F284D201838
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::12d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: 6gmie1815mzegtiuzwb34gbw6ni1ui9y

The EP93xx support and the boards built on it (Cirrus Logic EDB9301,
EDB9302, EDB9302A, EDB9307, EDB9307A, EDB9312, EDB9315 and EDB9315A)
were removed in commit 0900665e0193 ("ARM: remove ep93xx") in 2024,
but the board documentation was left behind and still describes a
machine family that cannot be built.

Drop the edb9xxx pages together with the cirrus-logic.rst index page
that only existed to pull them into the toctree. Nothing else refers
to either of them.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 Documentation/boards/cirrus-logic.rst               |  8 --------
 .../boards/edb9xxx/cirrus_logic_edb9301.rst         | 10 ----------
 .../boards/edb9xxx/cirrus_logic_edb9302.rst         | 10 ----------
 .../boards/edb9xxx/cirrus_logic_edb9302a.rst        | 10 ----------
 .../boards/edb9xxx/cirrus_logic_edb9307.rst         | 13 -------------
 .../boards/edb9xxx/cirrus_logic_edb9307a.rst        | 13 -------------
 .../boards/edb9xxx/cirrus_logic_edb9312.rst         | 13 -------------
 .../boards/edb9xxx/cirrus_logic_edb9315.rst         | 13 -------------
 .../boards/edb9xxx/cirrus_logic_edb9315a.rst        | 12 ------------
 9 files changed, 102 deletions(-)
 delete mode 100644 Documentation/boards/cirrus-logic.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9301.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9302.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9302a.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9307.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9307a.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9312.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9315.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9315a.rst

diff --git a/Documentation/boards/cirrus-logic.rst b/Documentation/boards/cirrus-logic.rst
deleted file mode 100644
index 8e0ffbb136..0000000000
--- a/Documentation/boards/cirrus-logic.rst
+++ /dev/null
@@ -1,8 +0,0 @@
-Cirrus Logic edb9xxx
-====================
-
-.. toctree::
-  :glob:
-  :maxdepth: 1
-
-  edb9xxx/*
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9301.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9301.rst
deleted file mode 100644
index 8af34be6c3..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9301.rst
+++ /dev/null
@@ -1,10 +0,0 @@
-Cirrus Logic EDB9301
-====================
-
-This board is based on a Cirrus Logic EP9301 CPU. The board is shipped with:
-
-  * 16MiB NOR type Flash Memory
-  * 32MiB synchronous dynamic RAM on CS3
-  * 128kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9302.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9302.rst
deleted file mode 100644
index 43dfb83da4..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9302.rst
+++ /dev/null
@@ -1,10 +0,0 @@
-Cirrus Logic EDB9302
-====================
-
-This board is based on a Cirrus Logic EP9302 CPU. The board is shipped with:
-
-  * 16MiB NOR type Flash Memory
-  * 32MiB synchronous dynamic RAM on CS3
-  * 128kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9302a.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9302a.rst
deleted file mode 100644
index 7283536ea1..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9302a.rst
+++ /dev/null
@@ -1,10 +0,0 @@
-Cirrus Logic EDB9302A
-=====================
-
-This board is based on a Cirrus Logic EP9302 CPU. The board is shipped with:
-
-  * 16MiB NOR type Flash Memory
-  * 32MiB synchronous dynamic RAM on CS0
-  * 512kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9307.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9307.rst
deleted file mode 100644
index 9006f2c9ce..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9307.rst
+++ /dev/null
@@ -1,13 +0,0 @@
-Cirrus Logic EDB9307
-====================
-
-This board is based on a Cirrus Logic EP9307 CPU. The board is shipped with:
-
-  * 32MiB NOR type Flash Memory
-  * 64MiB synchronous dynamic RAM on CS3
-  * 512kiB asynchronous SRAM
-  * 128kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
-  * Real-Time Clock
-  * IR receiver
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9307a.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9307a.rst
deleted file mode 100644
index ba3763c386..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9307a.rst
+++ /dev/null
@@ -1,13 +0,0 @@
-Cirrus Logic EDB9307A
-=====================
-
-This board is based on a Cirrus Logic EP9307 CPU. The board is shipped with:
-
-  * 32MiB NOR type Flash Memory
-  * 64MiB synchronous dynamic RAM on CS0
-  * 512kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
-  * Real-Time Clock
-  * IR receiver
-
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9312.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9312.rst
deleted file mode 100644
index 16ad7fbbf9..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9312.rst
+++ /dev/null
@@ -1,13 +0,0 @@
-Cirrus Logic EDB9312
-====================
-
-This board is based on a Cirrus Logic EP9312 CPU. The board is shipped with:
-
-  * 32MiB NOR type Flash Memory
-  * 64MiB synchronous dynamic RAM on CS3
-  * 512kiB asynchronous SRAM
-  * 128kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
-  * Real-Time Clock
-  * IR receiver
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9315.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9315.rst
deleted file mode 100644
index 5adb96696b..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9315.rst
+++ /dev/null
@@ -1,13 +0,0 @@
-Cirrus Logic EDB9315
-====================
-
-This board is based on a Cirrus Logic EP9315 CPU. The board is shipped with:
-
-  * 32MiB NOR type Flash Memory
-  * 64MiB synchronous dynamic RAM on CS3
-  * 512kiB asynchronous SRAM
-  * 128kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
-  * Real-Time Clock
-  * IR receiver
diff --git a/Documentation/boards/edb9xxx/cirrus_logic_edb9315a.rst b/Documentation/boards/edb9xxx/cirrus_logic_edb9315a.rst
deleted file mode 100644
index c44f873859..0000000000
--- a/Documentation/boards/edb9xxx/cirrus_logic_edb9315a.rst
+++ /dev/null
@@ -1,12 +0,0 @@
-Cirrus Logic EDB9315A
-=====================
-
-This board is based on a Cirrus Logic EP9315 CPU. The board is shipped with:
-
-  * 32MiB NOR type Flash Memory
-  * 64MiB synchronous dynamic RAM on CS0
-  * 128kiB serial EEPROM
-  * MII 10/100 Ethernet PHY
-  * Stereo audio codec
-  * Real-Time Clock
-  * IR receiver
-- 
2.56.1



