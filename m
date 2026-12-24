Delivery-date: Thu, 24 Dec 2026 14:55:58 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xgjIT-005GN0-1s
	for lore@lore.pengutronix.de;
	Thu, 24 Dec 2026 14:55:58 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id EC6D5200D7B
	for <lore@pengutronix.de>; Thu, 24 Dec 2026 14:55:56 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=XCtEh90G;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zp44XI+5;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798120557; a=rsa-sha256;
	cv=none;
	b=NFUmmFl9HYyJt35oVLsCpUzKtUxjTYKo9NDiRmsEmg8SnkhS6W24+6Xks3hW4PlF8pN9wE
	jRcJUBOrTX8HnqUNyfUjtbyzDdiCsvpUdNyoEF3PUi8yPuO/iUVC74hYqx20i9JKJJnqY/
	yKzMoaNvNTahboH0Mo1Ge4n9kyJi9vOVQxyyCevfanFUjz/Tu4bkCPARPiyMcF73XNXw5j
	0i7RWUgsFsCO64LktjzVMgTMEISPE9hnv4rUrLwcsR9929qZn6AThboos0nOorBNG0bV3O
	mYrgyv7h0wtMKPOpgdu5y7bdLzj6UfCW5Sv1BUldZul9ESQL4eb2jMcEXVJwog==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=XCtEh90G;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zp44XI+5;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798120557;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Ty9hSJW+lqmJAespGLxrWcSwhSJeTDYNsmO/jlERBMI=;
	b=Hpg/IDQTkyuuHjf2FYzfhDlxFHAZwYDLqO9fnH26WtW2LAadTuC6rWlWtlmpowFl1bfuJ7
	EJUAAt+wRLeC7OmDaKigzrCUOJdSoZyezT9OkXS2AuxE6URczaFUkpN9emAyKcVZguix+l
	0er1AECWMVNgXU1YWoCtjPSJJNaajgdR/UgfX+o1UHslnMxsYNlTXhvlNETiCvNA5KPetF
	coIyyjv1PFo+lDozvSQrX8C+2oJXZQBuMjv9X/dXyH/uQaF56sTdS0LZHErYAboelCJNnZ
	KyXMQGhAroz097zQJbXQGMQMWqdjLiqe1imMeFHIxfsnsA38CUxRgbXt0Va0+w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ty9hSJW+lqmJAespGLxrWcSwhSJeTDYNsmO/jlERBMI=; b=XCtEh90Gu6h3/sVslfXizg8y5Q
	ivT9QonQwmLFBDmn4QCy3z3hD0op//3dSId5lc/CVp+BFYR4gZeWya5T12EjAB9FUK7GDdQHjcfTi
	82sP/I0ITHpdvaceeXegzcQ43z3OxqKMSC7U1oaDSF6r+8TSRTcoahDnOb9tiWERZUgPcRNLWq7wE
	+WtK/QvuXzkRoJLzfU4IpQx2Bqo0n4sM2rab1TreEbb3wCgtuMBpGUb8jH0Q1v/mSbWSolCICAWEZ
	N0xSSGQHVx8eQykd0dP+XVWzaY70OA4ZZFc8hjkXuYrLNGXc9MZ1CseouMfIlWyDMSBHpsGKrVREs
	HkDRNPdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjH8-0000000FEST-3P6S;
	Thu, 24 Dec 2026 13:54:34 +0000
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjH6-0000000FERt-37Zo
	for barebox@lists.infradead.org;
	Thu, 24 Dec 2026 13:54:33 +0000
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-952e98a9400so309448485a.2
        for <barebox@lists.infradead.org>; Thu, 24 Dec 2026 05:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798120471; x=1798725271; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ty9hSJW+lqmJAespGLxrWcSwhSJeTDYNsmO/jlERBMI=;
        b=zp44XI+5UaL+T6NZLTu33UWijZcUJdYFr5cYHCSMPwfGv+MwBKFyJNUCwweYZP1Hit
         0pQTGwxkRZIGru4VktrtDmaDmQEwRXv2qyII95jkIwexhopZj7LiVpNWU1FicsTrmAym
         B/UUUrJmZWPekIRsvRth1vB786dkYGZiMPy8DIOWu3zNNKrjWD8xnU7xEj4v8Vvb3eKM
         zAaf2BpoMPODd5y5l2etITslNd1/yOGzxG+ESZDSbfa4bpiQnxhA6+9JdemvUPDGGEAF
         KCAyDG5/28Pg8IK/RwIXrDnadXnAo6iFWfvI1AELFhWQ+7sPaBvR0qaUokBBsvdcof02
         aNJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798120471; x=1798725271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ty9hSJW+lqmJAespGLxrWcSwhSJeTDYNsmO/jlERBMI=;
        b=J+yllG3SE2CS0evAOoTmQKIGKUyTFeywmTr3nonQS/XT8IXr9I6pU+iRxd1/L2wKTD
         vOvQuz2jvF2P1eyLl/lQFM7SWtZLDx9tC5oCgZ/8t9OOfnNO1cISXDsp5HmvAOPBjfAi
         q9qkon85GNnnoSCtWJvrQNXbzPthJSX61QQEDdW7vgE3o4cFwFlZNBT/RUPM0KFz5WYQ
         PVjzeu3FhqTDbX9Ig9tZhADUa5p2rnOiAYfva9vjFQnTOoTbDwLxDCgi01MuypqY0sPA
         A9heEu8UEfazg/oYLhgCBSYS0gdZogK0vifc4szPEpUBgFwllnYngXCmd5755jlwRLF0
         8jdw==
X-Gm-Message-State: AB4q+uGgsMLVrbE8dkJoNjxqQ8tdsy4OrDBBwr0/7VMaXDiXLwAqc5mh
	u3k1ku6TzXsvh8Kzc3oVUUwB/xc88x6Jvxr+H7LCqdpJhw+HzfT4Pq55fPaC0A==
X-Gm-Gg: AZFdTZe0G+Gje9hM/7rCumQ8+nS+WpKKV/AyLoT3vOQgml2h+YzoES6MWwmMXt7ZKx4
	XLt7VAWdfytMuGYovkrgqCe8d9gWMEeVX01ctiDJw+oyJkLL6TTDKOokH9DP1PJdIU3p6SHWILB
	QCw7jOm1mBTZRUiOtaiXiGZgbBkxprBGvFEC0lwjmFMC9AGd6O0whWVu0EPnKPlZy94dZmhOTmu
	Hf9eVxlf+nW9U1hflMymwJIdvjqpKes++/n/BGEYbT9HoslUfyyXKg8d9nk02jRk2Ko9oIoW8k/
	rxdOQozbVlgQ0FDZCJ2PgPyLLcfaizYbwdFDWQQddp/ccJyNkvi6D8xTDQGV68/zQhWWO6HmCUn
	VklQxD3RyQS3aBaF+1M+11mx/A1ATeDiwzLGzS2ZY39JvaMD4Zr2CmGWwhDlZu0eunfPzaFHe8m
	qfR9noN/Sm/kQV9+OcBa2nQZPxo4kKiOgedq3MAyyWHZNC5Da8RNHCLDgPmtisMMoCWJ29MnRo0
	JAOoYTORwRCRJ/aarXu7Og78yR2UrVf0QHc05xNU7hGl1+Pg92tTZ+6CzSnq3YorRFeQf6eySda
	+lWCYfPsUHdRQ27jvE5IFq3TZWqJx4qytG5W3cMQHihVOS0XM2dDcAOgd5UU7PMCGpnmeGLWP8I
	FZSuXU6Sq02Ylnci9
X-Received: by 2002:a05:620a:298d:b0:955:a5b7:c7b8 with SMTP id af79cd13be357-9562ba32685mr1702228285a.41.1798120470856;
        Thu, 24 Dec 2026 05:54:30 -0800 (PST)
Received: from gentoo ([95.161.159.135])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm1325602085a.30.2026.12.24.05.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:54:30 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] ARM: k3: keep the k3 debug_ll helpers private
Date: Thu, 24 Dec 2026 16:54:20 +0300
Message-ID: <20261224135420.2601828-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_055432_813270_D179D2CF 
X-CRM114-Status: GOOD (  13.24  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  include/mach/k3/debug_ll.h defines debug_ll_read_reg() and
    debug_ll_write_reg() unconditionally, while every other mach debug_ll header
    defines them inside its CONFIG_DEBUG_*_UART block. K3 needs them [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [95.161.159.135 listed in zen.spamhaus.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:72a listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: EC6D5200D7B
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[95.161.159.135:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[95.161.159.135:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.159.135:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	R_SPF_ALLOW(0.00)[+mx:c];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::72a:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: z3ioagtw8i1ptm3s4sc4ui5y6jjmocwu

include/mach/k3/debug_ll.h defines debug_ll_read_reg() and
debug_ll_write_reg() unconditionally, while every other mach debug_ll
header defines them inside its CONFIG_DEBUG_*_UART block.  K3 needs them
outside the block because its boards call k3_debug_ll_init() in the R5
image regardless of which handler CONFIG_DEBUG_LL selected.

The consequence is that the header provides the generic names even when
it is not the selected handler, so a board that includes it next to the
handler that asm/debug_ll.h picked redefines them:

  include/mach/rockchip/debug_ll.h:52:23: error: redefinition of
  'debug_ll_read_reg'
  include/mach/rockchip/debug_ll.h:57:20: error: redefinition of
  'debug_ll_write_reg'

Give the K3 helpers a k3_ prefix and map the generic names onto them for
the duration of the debug_ll/ns16550.h include, so the ns16550 helpers
keep working as they are:

  #define debug_ll_read_reg k3_debug_ll_read_reg
  #define debug_ll_write_reg k3_debug_ll_write_reg
  #include <debug_ll/ns16550.h>
  #undef debug_ll_read_reg
  #undef debug_ll_write_reg

Nothing else changes: k3_debug_ll_init() still calls
debug_ll_ns16550_init(), and PUTC_LL - the only part that may use the
generic names - still calls debug_ll_ns16550_putc() and stays inside the
CONFIG_DEBUG_AM62X_UART block.  The boards keep passing
debug_ll_ns16550_putc() to pbl_set_putc() as before.

Verified: k3-r5_defconfig with DEBUG_AM62X_UART builds the three K3 boards
(am625-sk, am62lx-evm, beagleplay) without warnings; a translation unit
including both mach/k3/debug_ll.h and mach/rockchip/debug_ll.h no longer
reports the accessor redefinitions.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/mach/k3/debug_ll.h | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/include/mach/k3/debug_ll.h b/include/mach/k3/debug_ll.h
index acbe6c230b..5d47fc5fb7 100644
--- a/include/mach/k3/debug_ll.h
+++ b/include/mach/k3/debug_ll.h
@@ -2,24 +2,39 @@
 #define __MACH_K3_DEBUG_LL_H__
 #include <io.h>
 
-static inline uint8_t debug_ll_read_reg(void __iomem *base, int reg)
+/*
+ * K3 provides its own register accessors and putc helper, because the
+ * boards call them from the R5 image regardless of which handler
+ * CONFIG_DEBUG_LL selected.  The k3_ prefix keeps a board that includes
+ * this header next to the handler asm/debug_ll.h picked from redefining
+ * the generic names.
+ *
+ * ns16550.h wants the generic names at the point of inclusion, so they
+ * are mapped onto the k3_ ones for the duration of the include.
+ */
+static inline uint8_t k3_debug_ll_read_reg(void __iomem *base, int reg)
 {
 	return readb(base + (reg << 2));
 }
 
-static inline void debug_ll_write_reg(void __iomem *base, int reg, uint8_t val)
+static inline void k3_debug_ll_write_reg(void __iomem *base, int reg,
+					 uint8_t val)
 {
 	writeb(val, base + (reg << 2));
 }
 
+#define debug_ll_read_reg k3_debug_ll_read_reg
+#define debug_ll_write_reg k3_debug_ll_write_reg
 #include <debug_ll/ns16550.h>
+#undef debug_ll_read_reg
+#undef debug_ll_write_reg
 
 static inline void k3_debug_ll_init(void __iomem *base)
 {
 	debug_ll_ns16550_init(base, 26);
 
-	debug_ll_write_reg(base, 8, 0x07);
-	debug_ll_write_reg(base, 8, 0x00);
+	k3_debug_ll_write_reg(base, 8, 0x07);
+	k3_debug_ll_write_reg(base, 8, 0x00);
 }
 
 #define AM62X_UART_UART0_BASE	0x02800000
-- 
2.56.1



