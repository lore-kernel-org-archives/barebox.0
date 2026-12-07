Delivery-date: Mon, 07 Dec 2026 13:07:27 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXV8-007I7P-35
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:26 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 776CD2024B9
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:26 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qeDOaQvT;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Oo7/NixB";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645246;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=DDzH2JstDcU/hYNMRkhgrriRfOuNEX4dp3e5NF2ogck=;
	b=Cfzs42X/XfnTsb3C96Zk9Y1XiSoovj+W3AzC/GVnXe8YbjrctRbDcyWNdHJ1EFnTVHD3jW
	I/QJ+vC8e4bFGhQ/YN7xoV6PgpmuYklE4YFPHdl64QxcGkngi6Ai4LaQhM4VkujBY97VUf
	+zNXicR1LlGrXNBXE9nhZ7C0dROfurVUK2j4jUn8NAJszxNynWih/lIRiE6kS8LKejQ7tS
	qFubC5sp2bvCeVaOUXkPPRk8cKNm6QEgGvJFrSvBT0BQAs8+AiqSOEME07lWfmZ4XSPVNY
	qU7r+qVpk7SvuqmZpy/hac0uIiDFgTFNvGPtupk0qUklXSMR0+BqXKJqHM4Jqg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645246; a=rsa-sha256;
	cv=none;
	b=C3dN8BVNOCWnjJ4u3ed9tYvL9bBVHYJDBxQ+ZZc/zZ0Qg5mnhbSaO2tUODpQlMoW3xyomC
	86BRPww2o4j4GCwK8qXGKPvjTzsUQNP+NtYeS9RW6EyuOvo9d0Vpqt0s28EG4JJo2q3x98
	hYA3/HcZWD6xK1uvtVnQj33BO1M+KX2MgbM8r3rHj1ogcFquOT46d+ZkSIzd+/cwtjDcml
	FKtyVfsitvbFMvkhiFBfINTfukAVBtK+TGpq1WdG0DLxMtayNBhCdoe1DEU2Rkq7nPA9h+
	Bne+VUS+KG/4VdaNR5bFkY/6S2N1V6oEMLRUkt7wzcvhS6newYjZHf9xQBMKgA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qeDOaQvT;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Oo7/NixB";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DDzH2JstDcU/hYNMRkhgrriRfOuNEX4dp3e5NF2ogck=; b=qeDOaQvTjrDIXg
	UeKapHq0EAizEcUt4GlcCndNBVS0Kz4VsB2WhZUvefM424v6nJNGECamWAziThHE/bmIhYufzTkdv
	dfTt90WFElaXLtsLSuef/iTXRIpDu73koVb4UTu2oBWB/hKIB6bEYt2IzeoM7VwHcEcTuwKrlcjD6
	2f8tn/NjNuiIWowwJTkEH3ji4PUlWxVaqIiFRa/CrYBDD9LwZgGwfnqubD8Cxqb3sNSMd8uYBeehJ
	BYaYNMTOUpGrZAssYpItFJ8wh3Q3LY6sA6BRu36zCtb5zGU7WpkrhgOsIeBUKzkX5BBOqb+R2i5EU
	yw7toikgjGjeO9IAtTFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQX-00000005VKT-06Eq;
	Mon, 07 Dec 2026 12:02:41 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQR-00000005VBQ-2pq2
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:38 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so2638354f8f.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644953; x=1797249753; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDzH2JstDcU/hYNMRkhgrriRfOuNEX4dp3e5NF2ogck=;
        b=Oo7/NixBxdc/ECfj68Pkju5FS7spI97flNwwJeNdHNVdtfxPR5tsIT9Nrfa9oWZo5A
         8g0rjzDijau9AgXWAv7dfocBujmDTVH0c9ezfdz/gE1yd3Vliw6SiW1RtMp7yP8Gj6Vb
         PGso8vBbFBRD4bF+9zHUqjEhEhSGOudmaU4YkXInWvEKW6GtQ9oplIUuFKFixr8SYJaz
         OFBj+Qa10MXrD3LiMd4eNI7zkq3iq9Xyc5OFSUVrXog7Qc/HD1XB3eWY710twxC15Ghf
         lWYm6nLLuGCIrrP9wWvuOLb8xQYq6GKiZSww8PdF7jx5sS5iZ5dg8X4UxaXiQnPMI+xq
         xVqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644953; x=1797249753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DDzH2JstDcU/hYNMRkhgrriRfOuNEX4dp3e5NF2ogck=;
        b=AHk0yvkuenGZr7tfqgbaO3ZH9R5bpVJJvXiioVWBmIWjK74yn8sYixS2jeuT7Ug50c
         LJJd0lbEVl2JWUIde/bvGBfbZCwas16yhdbYALPCiNv8UeEPA7U54VLbTswIeFhxzThW
         Vd8wAhWLpDzNRERrggj7M2xZ+0wz/2rSbxZvAaNCsArtZnV7UCz6xt2muNR7Q1il2CLY
         avcmVl+tQLrWNVvFP+Zo09e9rCPf9N1b4aCEhhaiNA9krtU0i5RH7BClOGhodCQLrTgD
         PkhNzlY9R1ymK6y+SWucQt3KAxv9Gxr5wRxuivbrn7Mu8AA0lc05lBiI10YtY8ZHwxOb
         d56A==
X-Gm-Message-State: AB4q+uE8Gh6mpX+27CagKzDr11tFqKPahKjRHE+N6JsV4MQfdmFrlr1Y
	RlWwIgFlQNr/aYubRQ3N+1U50qFpCyE2u6FgIGS7kAVSuen4XmxQEIiXZTLqdZNb
X-Gm-Gg: AZFdTZfYSG+hxaS1Ignp/3+A/cosMmt1a8VPLNgA/G5Alcb7aSIB0T02CxYbITv3zD6
	zadWdWlr3shT3JRzE7LGMZFhHQPuzfIKNzTQZ3hw1KTY3TB5mSKxWJrpEmv0GgFdb59wnJLGbUj
	VJ8Ipfpqkkx9BzNvJU1Ajx92Sp87GuSk1HW5a+5LC2A8CpJAhyKVnRao0aUZ6WupILsEKU/d3Jg
	GoDmUQ/B++c06n6bSW6w/ryM49JZkGedThdZg+yMUeiu1teV8e8AR2rTXkSBFe1ksm7MZXZeDBI
	dTI0nYXWvEN1nOJnOUOvD49OhbiXlO2JHYplDZFDGm0Kewl9/ZyVSDYrfpmqRo2P03pTcV/TIbI
	Pn0d+1DQuevfqpKVG0rp7jeuxDXYxqdjkdXlHc3rGllXMJnbsQTsoFem/Fejzqo3G/RhT54Jd2F
	dhTbgZPu6DaBJKtRcc/lGgLNB++UOk2P5yEcZZIH10Ga3XNcwlLCq0Fa0kBWFqaj2SatlTaOBqa
	TNUmr42VzAmfN3l6pG8AwFO+npnboWY3o4s8WzZjAhwfe1IkfRpI6b6eF78mxYXU2x31y8nImOo
	8i9yJfmWFsrCSP1F+MHwmB0++RlepkKVzg==
X-Received: by 2002:a5d:59c5:0:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4d1ead4ec03mr21971197f8f.42.1796644952348;
        Mon, 07 Dec 2026 04:02:32 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:31 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 18/30] lib: add abort()
Date: Mon,  7 Dec 2026 15:01:53 +0300
Message-ID: <20261207120205.1383217-19-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040235_899375_D16A5F9A 
X-CRM114-Status: GOOD (  13.40  )
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  gcc implements __builtin_trap() with a trap instruction where
    the architecture has one. Where it has not, the trap is emitted as a libcall
    to abort(), which a freestanding environment does not provide [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [209.85.221.50 listed in list.dnswl.org]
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
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 RCVD_IN_MSPIKE_H2      RBL: Average reputation (+2)
                             [209.85.221.50 listed in wl.mailspike.net]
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
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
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
	RCVD_IN_DNSWL_NONE(0.00)[209.85.221.50:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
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
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 776CD2024B9
X-Rspamd-Server: mx1
X-Stat-Signature: wrekobtreeoqoubkrqrktsbroxx9b391

gcc implements __builtin_trap() with a trap instruction where the
architecture has one. Where it has not, the trap is emitted as a libcall
to abort(), which a freestanding environment does not provide, so the
final link fails:

  ld: fbtest.c:(.text+0xd94): undefined reference to 'abort'

openrisc is such an architecture, and the same link error is reachable
today through CONFIG_PANIC_TRAP, which calls __builtin_trap() directly.

Provide the missing function next to panic(), the way Linux does. It is
only reached when something already went irrecoverably wrong. It cannot
call panic(), because in the configurations where the trap is a libcall
panic() itself ends in a trap instruction, which comes straight back, so
halt the way hang() does.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 common/misc.c       | 12 ++++++++++++
 include/linux/bug.h |  7 +++++++
 2 files changed, 19 insertions(+)

diff --git a/common/misc.c b/common/misc.c
index 66d2e7545d..81267f5e48 100644
--- a/common/misc.c
+++ b/common/misc.c
@@ -399,6 +399,18 @@ void __noreturn panic(const char *fmt, ...)
 }
 EXPORT_SYMBOL(panic);
 
+/*
+ * Some architectures have no trap instruction, so gcc turns
+ * __builtin_trap() into a libcall to abort(). panic() would be the
+ * natural response, but it ends in __builtin_trap() when that is the
+ * configured panic action, which comes straight back here, so halt.
+ */
+void __noreturn abort(void)
+{
+	hang();
+}
+EXPORT_SYMBOL(abort);
+
 void __noreturn panic_no_stacktrace(const char *fmt, ...)
 {
 	va_list args;
diff --git a/include/linux/bug.h b/include/linux/bug.h
index 8ea5f8d1b2..d8cf89921f 100644
--- a/include/linux/bug.h
+++ b/include/linux/bug.h
@@ -6,6 +6,13 @@
 #include <asm-generic/bug.h>
 #include <linux/build_bug.h>
 
+/*
+ * gcc lowers __builtin_trap() into a call to abort() on architectures
+ * that have no trap instruction, so it has to be available even though
+ * barebox is freestanding.
+ */
+void __noreturn abort(void);
+
 /*
  * Since detected data corruption should stop operation on the affected
  * structures. Return value must be checked and sanely acted on by caller.
-- 
2.54.0



