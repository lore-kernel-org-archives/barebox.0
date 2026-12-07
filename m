Delivery-date: Mon, 07 Dec 2026 13:22:14 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXjS-007IQO-2w
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:22:14 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2E0D52024B9
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:22:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="OjFiHq/j";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o1lHCgAF;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796646133;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=D+mFMxWSugXh2iAblOKlf80FqH0ArxQmF23AhZAroCg=;
	b=QhrNfZnw9YrtBzMtn1z0Yt+2KMlUH5w11N6oQcRieFE9J0tDcrBgsJsNVWt+oi8ms/wnms
	m4B+K2PjN1oat57vU8jGiie7c4/p/oKZpxWMjHoe4T0pxj6mfWDDpUw2NoptZ5kUBQ9p62
	aQz1N5MXbAc4+YLIcu/809bKIB96rALJjGKP4kEa1epppZiVbMPjkp8CL8YqG6RCmZ7kYH
	VVSzkjDq74R2pDXrHJzIhbckhQZoQO9psPuf0oo4raK2OYJDmlxgI6/+iOwNy+0Vto7miZ
	T/vffZO6l0K4kicL/ypS4mb8XrABI1bsSWPnEjhz49UAhRkQTQw4ynVUQe3ldw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796646133; a=rsa-sha256;
	cv=none;
	b=RoThDCON7PqOR43Wl+FpCAB0CUhFvfPq8pQDf/MvXtO0/6bstbGxxYYnTR78rMKJYyuYLZ
	8YjW9wHP1wpIvgQgt9EfckgYL5GgFtQSc1YPqnZ2MQEsbdMG4aqwlE9XkfdEyVrKk7IvAU
	IuuPkl/sHwqXfXMENAgJC2XKhJOjpqXJBvhFiJV10QSuEiPbFOQn9YCU9X+Jh7Zdx4LY45
	pUGn1gP691ygLYed3wNCgYLVWugnHumb7dsQ8JLkPYtzRY9LEBbaDRABuVxahgP9nesYqc
	sw1K4Bh86TkiPVrw90oUqLTiu4lxYi8TRa6R0lZ19uyOeWpZRJbCUh/DvjQDBA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="OjFiHq/j";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=o1lHCgAF;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+mFMxWSugXh2iAblOKlf80FqH0ArxQmF23AhZAroCg=; b=OjFiHq/jiLYcA5
	Th70qZQn7zadgvjiqRlsifOyLw3yh1ITD4VGXh0eYkDlczFh/bxQVvF8rDRe6ocSIgvRTEQmp7LpJ
	egv7mBhQM80aHFDTi9BJWVpotuN6Ah6xhjI/+Z0g3TcaVBWKI6sEYtgQx+jHUmsfPFpolcKGoP3jZ
	q08XE6oq2TmFlQxQoKTcthzbLO8sBy6dyQQufbJUC2xt2l8EcEU7USl0HXA+ukYEInron4n4SSKEl
	akrztDGdZ5qwppa5JIYq6uE0QIeVh+E4ccnqzs4sPyUipNnaI9ugJKts/lLQFz3BNoQMvsdv8IkwB
	cl72Wdquezug5AShDfxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQM-00000005V4w-2SUp;
	Mon, 07 Dec 2026 12:02:30 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQJ-00000005Uvu-11vg
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:29 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb61185057so18373235e9.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644945; x=1797249745; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+mFMxWSugXh2iAblOKlf80FqH0ArxQmF23AhZAroCg=;
        b=o1lHCgAFIU8Cxe/ZfFDHPlfvLw0KW3FuAkew73swLeps4xPr2U5p2fQ3gcNZoqXMnu
         l6VNrmOUXYFnMHrWOujOe6ZmDCRZ7oahz6xp2tGDrEX3xC0eQLUNxWa1CbJAG7w0xjyg
         Sja47s8Dg/MuifZkhgMuCcGsZkgFqkceGxg+v9F2Roz/IXX94NpC8+K2UQFdIsh8kNKX
         ish2QqQE0t6sbZSb9CxUD8/ySKZPC3ZcDQ5OFqAYjxbl/PafN0QJubDSzdAByxjomtKe
         /GXqZ3AfWiXC0qTjRqsBbBApI7Z9m/c6y1LaPPbvFKkK5GJPFwzSsb/ARjkRAG22w3Es
         izJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644945; x=1797249745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+mFMxWSugXh2iAblOKlf80FqH0ArxQmF23AhZAroCg=;
        b=OoGlsQ1lrG+b4T4cayLe6E3+RdhWenYQ9QlSBvEIh2n3H0xkOMhgLGywmHncZw+/9K
         KKP36cYLzPsCiCC0Kw2MUbUR2X1PdMwSOo/9gDX1debmr4RoyScofrUWJOCvwMD+gsIt
         6TG8lKyAKqjm7BRZx6Bp4tcDqGnCiaScmUhFcZeoP7MvfHgPMjBV9T2YQbZYstOdvydG
         jMhp/CDFL/eRD4Iv+fySpCYZGS9ziqA6QXhD6fHNseYb596CVFcB0RT+v5Z4pmeSAxhQ
         AHwxIYWjWWYK3SOQ1Q5pKdk/Z4ISAPwGtkQ85VTxnS/++2MkKmUodlE6rpSmUYPSvPIi
         V8ug==
X-Gm-Message-State: APuU4Z+UrDa/ITDUzRirpfhU8650CNOlcx5UfVMkST+5DCnsChKHjvS5
	QsUrw6rXn32XU0JYbloRo9/a7Xtz+NX1DSHR4GchPq0X0QJC87lZQxrWbliWKt/o
X-Gm-Gg: AZFdTZdYaZQuZMDLwandQcLIsP+LLrMpHHRa1VK5dWRvp0xctiax//ni02TJh5HXcfP
	BQsCLtDIFkjZ6VtddoQ85JXYb31NxWBhV057MyTok5MrbQtUglNdXJP7Cazkhr1gPu6ZOzu9Hkd
	NAFsQxfy5/2dmOeSP2fITYNsFN3rBtCY0R1rQdkxGitDPXmt5BpQzxTlnosUK75wfJYtdJnnep8
	RdZCsPvf/gZV1U/us3pK9RPw39BzRRY3Nw6Ase4uARDTSwSH+msz572Q6mqtV83oF1H/kgvjDW5
	eoVFURjoKNCbHoyx5ElT+X64Yd17j7dZUaql3uBB5l0g9ZWExANTQbRNBGqCvgbBTRZ62tVQA2j
	s69IFVuPnRUHdhqo7bEOY/5onorSo2dPkKjeA6G4OoLNmCzSbXlBokHcQDfShe73kxjuD7FsvqM
	i16gvjzDW0KSQbJ8dxYnleQAY+VRz8sE9NxPL2t/LuPgswDY+46Y3dliVerW6W4BIgAykezGgzG
	VfXFc/T6jieL77ZU7vRrcdN1xNdOjo2Yk6a85Id56LKozqg38RPNVs2GnmHrxCMEQwAvR44SpcI
	YH7OeNXwiY+N9OUULmOhaidXAgPfo1p0YQ==
X-Received: by 2002:a05:600c:4505:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bbeb8d54b0mr218708535e9.32.1796644944382;
        Mon, 07 Dec 2026 04:02:24 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:22 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 11/30] of: provide reserve map stubs for !CONFIG_OFTREE
Date: Mon,  7 Dec 2026 15:01:46 +0300
Message-ID: <20261207120205.1383217-12-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040227_301593_3F765FDA 
X-CRM114-Status: GOOD (  11.70  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  of_add_reserve_entry() of_del_reserve_entry() and of_clean_reserve_map()
    are implemented in drivers/of/fdt.c, which is only built when CONFIG_OFTREE
    is enabled, but their prototypes sit in the uncondi [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:334 listed in]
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
	SUBJECT_HAS_EXCLAIM(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[4];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::334:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 2E0D52024B9
X-Rspamd-Server: mx1
X-Stat-Signature: 87kjwemfu6togke7arwxxwhkokexjgmr

of_add_reserve_entry() of_del_reserve_entry() and of_clean_reserve_map()
are implemented in drivers/of/fdt.c, which is only built when
CONFIG_OFTREE is enabled, but their prototypes sit in the unconditional
part of include/of.h. bootm_boot_cleanup() calls of_del_reserve_entry()
without an OFTREE guard, so a !CONFIG_OFTREE build with CONFIG_BOOTM
fails to link:

  common/bootm.c: in function `bootm_boot_cleanup':
  bootm.c:(.text+0x549): undefined reference to `of_del_reserve_entry'

Move the three prototypes into the IS_ENABLED(CONFIG_OFTREE) block, next
to of_get_reserve_map(), and add static inline stubs to the !OFTREE
branch. This follows the pattern used for of_get_reserve_map() and keeps
the OFTREE build unchanged.

Fixes: 8eea7a84b975 ("bootm: delete initrd reserve entry on bootm_boot return")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/of.h | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/of.h b/include/of.h
index 993315247b..c507d384e8 100644
--- a/include/of.h
+++ b/include/of.h
@@ -82,9 +82,6 @@ struct of_reserve_map {
 	int num_entries;
 };
 
-int of_add_reserve_entry(resource_size_t start, resource_size_t end);
-void of_del_reserve_entry(resource_size_t start, resource_size_t end);
-void of_clean_reserve_map(void);
 void fdt_add_reserve_map(void *fdt);
 void fdt_print_reserve_map(const void *fdt);
 
@@ -160,6 +157,9 @@ struct cdev;
 #if IS_ENABLED(CONFIG_OFTREE) && IN_PROPER
 extern struct device_node *of_read_file(const char *filename);
 extern struct of_reserve_map *of_get_reserve_map(void);
+int of_add_reserve_entry(resource_size_t start, resource_size_t end);
+void of_del_reserve_entry(resource_size_t start, resource_size_t end);
+void of_clean_reserve_map(void);
 extern int of_bus_n_addr_cells(struct device_node *np);
 extern int of_n_addr_cells(struct device_node *np);
 extern int of_bus_n_size_cells(struct device_node *np);
@@ -567,6 +567,15 @@ static inline struct of_reserve_map *of_get_reserve_map(void)
 	return NULL;
 }
 
+static inline int of_add_reserve_entry(resource_size_t start, resource_size_t end)
+{
+	return 0;
+}
+
+static inline void of_del_reserve_entry(resource_size_t start, resource_size_t end) { }
+
+static inline void of_clean_reserve_map(void) { }
+
 static inline bool of_node_name_eq(const struct device_node *np, const char *name)
 {
 	return false;
-- 
2.54.0



