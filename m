Delivery-date: Mon, 14 Dec 2026 15:32:44 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd76a-001up2-2X
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:32:44 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3C24F20013F
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:32:44 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IeA9gCb6;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XNm1EMyO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797258764;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=DzHW0pH6JxQV1Ta8RK+CM9NGaGiqK/BuOjch5HQ0OQc=;
	b=BF/N7KzeE+VtVK5JOUqnRzzcxZAxwDco80YY3Fjen6tMTIJoeW8GX3q+sp8VCO7lYP5OVl
	VF63Nv1ESz/zgEQj+C539/OAsAb6KByr0SzghecU3ikbkU3imywZmNNeJUcy9vbjvzHbNI
	tqHToAnzPBrUhwuuxAdeT7sBWRIN48b9bEMG9ow9bEY6deKwsr+6+8ZabLhRtzw4hiByWf
	szg2E/hOqKHPclc2Ke8jiRjV13+JqGF3tI7UYDXmEC0QgNSjSHkU0pr6OHG4+gA5UJtsQt
	4dMjjzH/80JPUWwwcBhAZA+W29G+NUJes3T84xOe8SqxH94ZTniJBcnXvLT7DA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IeA9gCb6;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XNm1EMyO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797258764; a=rsa-sha256;
	cv=none;
	b=ShsYvxjyyIcp0VY/8gESCkgzmWp6CiVms1/QGgVZjVHc1rX8UVJ0FrhObva1OHGzFApquZ
	5KSYYocoGdvOimbS/OLW+67QbxBYiLyKeiW8tmUFZjSovlHIxnYDFsh4tnhf0VBSSwyoVc
	BZ0rW/neIh5sunWeM9Qb64hkRI8KvkTxaxMIaUz9zkbRaB4oEbGIRtifA3WzlXId/XVGIf
	EoDo3zJHgkXkPCfvOZxImsXKruv5Mucza6A5bTfQqSmW/F8lZQWxsSyU1BELdhhEvnnpMs
	hKxDJkW5Be/dKaNh2JsftCNjR0tvIrVjhuMQxGujw3kpORr8nXanQqGlvQ5jew==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DzHW0pH6JxQV1Ta8RK+CM9NGaGiqK/BuOjch5HQ0OQc=; b=IeA9gCb6CcZqUo
	MkEkeG+jAuO5R0UiAeSiqMjS8TTM2g4CfgKuN+u6aticzxajrM6fLje/90xZP+GdHRTIY2maMhnye
	DEM6S73YYdlAh2AyiBH5nHqDugodykInjRG2w5zYCA8ASThabKeF6OkD/u6P+76oszwNYWRcyLOLL
	kpQbXDiLq7Gv9xN3c6peZJtxBrpswvLtxJDLYRYWqI534HfjK3mFLo8l+YV7u3reVd1plQrgdaELS
	45brKj42Lz9f4Pq6dNMeD5fibOIZg0+54SGi8ggnxgLtf0dHmKjsxqTWFUMzoyYtht0RpmpLmKMQz
	GZExNwJGkjJdT9IM/VWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qZ-00000007nQP-1Koh;
	Mon, 14 Dec 2026 14:16:11 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qW-00000007nN7-2qnr
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:09 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc28257948so33007475e9.3
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257767; x=1797862567; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzHW0pH6JxQV1Ta8RK+CM9NGaGiqK/BuOjch5HQ0OQc=;
        b=XNm1EMyOSjtmRD2+fm4fjW0ZioSgGfOk3zg9+Qdu9Rx7joc0hTld49kWujYi+ZLE5M
         tYVRyq6G6rBsYye+TT+FyA2Lw8Q+rdKUCIZk/7np4Yv8flWg2YkqClr7H1Pa0RUQSK2m
         EdlyCluqd3Zq4L68Rw7+o57bXuWxMzqCGCpGOmDSLPM3xkWdEpRyR2uVn3sMiXuN6Vn/
         pmIcHwC6fWFLEQMv2fl6N1266pyME8U47dYncB6R5g8vHBuU1sxv0mZr7w39iYTZbr9B
         5OXgk596wouIXBwZmjxurRrnj5kN7jnvqKYQHB4VadkU9mbrnnj4vxxnWEnrU9usLJZ5
         QTNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257767; x=1797862567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DzHW0pH6JxQV1Ta8RK+CM9NGaGiqK/BuOjch5HQ0OQc=;
        b=qm2eOlTkp/7n+SEJpcaPon1voOfqXu1GynEAzUcGTbD1MrTc5JeaM+vXL/fqjNIahK
         3dqOrjkwjGaUFfBhn6HW0CfoAtUOvaiDxV043seC2GJW3C0OLWisIfciuaZhcaYnE3X7
         UBSBlHRWLfQIZVf77Zj9Nn/Bh3/jCovsE9+R1LeAtYYY3WBiaVBLFeF1/DiJoEu1qv39
         Q9NvFSSH+seBoWQ3crxLjRDXTkxZ8foskRRJ9uS0yv5CRyK7XT3btYai4gt5U3jvlxzy
         HxeShKxJj2+BqniNiQbPf53GQjG/cD+HE4HyS8F5nXsg4V3t2q/ZFFptHvHRmGwNx3qL
         nMNQ==
X-Gm-Message-State: APuU4Z/zAGHpe8K1UunceSF5oxZSa8Qu8csUgHm3wMO/J2QI78xqhTYm
	nRRMYaW8DUKsKU996OD1Shjh71dgd8cntlild24rM7+U4F5sehAk1TF4GQ3B4GjDIvk=
X-Gm-Gg: AZFdTZeH25O1atfWreKtL0MJI5ZYc6ZI6xLcC4jqx85su/AIX5eQQveC3GRP0ex9XA0
	9fFceL2Kg3WuYYMVzuWSf9Jj7sE/BvHJ02+wXUWYXVkLfL2Yl5QI+LITDCfPncVz4Rg5BXGgKJM
	S+tIpZzsVDtg/juuRzHzm2Y+UQN2kXSr7aDCzx1XenISCEcOwcPCTMeTRJJRoAIf78xNMc/k9y+
	O9IyWjZbB4fshgRJm1cRdXCk1+fWibldcaceG5dOYhBtvg0hie7z655HvkOGVuY4TQEDPUmubNC
	Urp+Ki1GmbL+0t6BsjhgySv9nJsxBHCy2J/S0oz9Hl0yQEbl7KLY2P73guexDKQelrRNT5RPYiv
	Ge88T3woF9UK4Pogar63CF4VOXnpLe2uYPXdvn3sxFPO0do8uv09vHJ+oG3hdDT1+QAoNwjiCEy
	gdYdQPJMGeARZiYUFl+rFRl+cxMNBfU4zj+zQsdRCbb0dTiOXW58QXfZ7NeKclimnieCCDwSw6F
	f6bLhKTX7ugYFQicHSZHlwSiuVSiuG4h1cn8zquFlDv297nVF9BwzqPbcd/IGdQaVlufL6M1t5y
	Q9MPLZfYnU8lyQRp0FwZWmireEUDoIko+ZjdmFOIS3gwDx2YDw8kIFr3wPjQOYThrttz3g==
X-Received: by 2002:a05:600c:3c89:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bc34d7db05mr134818825e9.24.1797257766879;
        Mon, 14 Dec 2026 06:16:06 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:06 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/8] bootargs: guard rootwait helper on ROOTWAIT_BOOTARG
Date: Mon, 14 Dec 2026 17:15:53 +0300
Message-ID: <20261214141558.395767-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061608_865634_D39A85FE 
X-CRM114-Status: GOOD (  10.68  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  linux_bootargs_append_rootwait() formats linux_rootwait_secs,
    which is defined in common/bootm.c and therefore only exists when CONFIG_BOOTM
    is enabled. The function itself is compiled whenever CONFIG [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:332 listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Queue-Id: 3C24F20013F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::332:received];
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
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: rh8n1p8y7wr78bauxz4f8ak8y5j9wdx6

linux_bootargs_append_rootwait() formats linux_rootwait_secs, which is
defined in common/bootm.c and therefore only exists when CONFIG_BOOTM is
enabled.  The function itself is compiled whenever CONFIG_FLEXIBLE_BOOTARGS
is set, so an openrisc defconfig with flexible bootargs and without bootm
support fails to link:

  common/bootargs.o: in function `linux_bootargs_append_rootwait':
  bootargs.c:(.text+0x214): undefined reference to `linux_rootwait_secs'

CONFIG_FLEXIBLE_BOOTARGS does not imply CONFIG_BOOTM, and the helper is
only useful in combination with the rootwait fixup, which is gated on
CONFIG_ROOTWAIT_BOOTARG anyway.  Provide the no-op stub unless that option
is enabled, like the bootargs.h interface already does for
CONFIG_FLEXIBLE_BOOTARGS itself.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 common/bootargs.c  | 2 ++
 include/bootargs.h | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/common/bootargs.c b/common/bootargs.c
index e6c7089dc2..493486ed5e 100644
--- a/common/bootargs.c
+++ b/common/bootargs.c
@@ -56,6 +56,7 @@ const char *linux_bootargs_get(void)
 	return linux_bootargs;
 }
 
+#ifdef CONFIG_ROOTWAIT_BOOTARG
 char *linux_bootargs_append_rootwait(char *rootarg_old)
 {
 	char *rootarg = xasprintf("%s rootwait=%d",
@@ -63,6 +64,7 @@ char *linux_bootargs_append_rootwait(char *rootarg_old)
 	free(rootarg_old);
 	return rootarg;
 }
+#endif
 
 
 BAREBOX_MAGICVAR(global.linux.bootargs.*, "Linux bootargs variables");
diff --git a/include/bootargs.h b/include/bootargs.h
index 93ec621ad1..23c856f90d 100644
--- a/include/bootargs.h
+++ b/include/bootargs.h
@@ -8,13 +8,16 @@ extern int linux_rootwait_secs;
 
 #ifdef CONFIG_FLEXIBLE_BOOTARGS
 const char *linux_bootargs_get(void);
-char *linux_bootargs_append_rootwait(char *rootarg_old);
 #else
 static inline const char *linux_bootargs_get(void)
 {
 	return getenv("bootargs");
 }
+#endif
 
+#ifdef CONFIG_ROOTWAIT_BOOTARG
+char *linux_bootargs_append_rootwait(char *rootarg_old);
+#else
 static inline char *linux_bootargs_append_rootwait(char *rootarg)
 {
 	return rootarg;
-- 
2.56.1



